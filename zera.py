#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
zera.py — Zera Derleyici Prototipi v0.6.0 (Faz 3D: string NUL + modül arama yolu)

v0.6.0:
  - String literallerinde .data bölümüne otomatik gizli '\\0' sonlandırıcı (.uzunluk değişmez)
  - Modül arama sırası: (1) çağıran .zr dosyasının dizini, (2) ana giriş dosyasının kök dizini

v0.5.0:
  - Fonksiyon işaretçileri: *fonk retty(p1, p2, ...), adres(fonk), dolaylı çağrı (call r11)
  - Türlenmiş pointer aritmetiği ölçeği: p + n / n + p / p - n (eleman boyutuna göre)
  - 6'dan fazla fonksiyon parametresi (System V AMD64 ABI stack aktarımı + 16B hizalama)

v0.4.0:
  - x86-64 encoder düzeltmeleri (str_i REX/imm16, tekil REX birleştirme, lea_rr REX.X/RBP)
  - System V ABI callee-saved RBX koruması ve yerel atama genişlik düzeltmesi
  - yapi içinde *bN ve *Yapi pointer alanları + zincirleme erişim
  - String uzunluk erişimi (s.uzunluk)
  - İşleçler: mod (;), sola kaydırma (//), sağa kaydırma (\\\\), bitsel NOT (~)
  - Explicit işaret cast'leri: i(x) (işaretli) ve u(x) (işaretsiz)
  - Döngü kontrolü: kir ve devam; eger/yoksa/dongu blok kapsamı (lexical scoping)

+b  → x86-64 komut baytları → kendi ELF64 yazıcımız → çalıştırılabilir (NASM/ld YOK)
+a  → aynı op-akışından NASM metni (karşılaştırmalı doğrulama)
kaynak uzantısı: .zr

ELF şeması: [Ehdr][Phdr RX][Phdr RW][.text][pad][.data]
  PT_LOAD#1: offset 0, vaddr 0x400000, R+X (ehdr+phdr+text)
  PT_LOAD#2: offset D (sayfa hizalı), vaddr 0x400000+D, R+W
  Section table yok; sembol çözümlemesi derleyici içi (reloc yaması).
"""

import os
import sys
import struct
from collections import namedtuple
from dataclasses import dataclass
from typing import Any, Optional

VERSION = "0.7.0-proto"

MODES = {
    "d":  "performans (debug kapalı, GC kapalı; heap manuel: yeni/birak)",
    "k":  "debug + GC (debug: satır izi + sıfıra bölme denetimi; GC: yer tutucu)",
    "dg": "GC açık (yer tutucu), debug kapalı",
}

KEYWORDS = {"fonk", "dondur", "eger", "yoksa", "dongu", "kir", "devam",
            "son", "yapi", "ekle", "sabit", "umumi", "mahrem", "ve", "veya",
            "degil", "bos", "yeni", "birak", "kume", "unsafe"}

TYPE_WORDS = {"b8": ("b", 8), "b16": ("b", 16), "b32": ("b", 32),
              "b64": ("b", 64), "k32": ("k", 32), "k64": ("k", 64)}

INTRIN = {"adres", "boyut", "hiza", "sistem", "be", "bc"}
SIGN_CASTS = {"i", "u"}

# ---------------- x86-64 kayıt tabloları ----------------

R64 = ["rax", "rcx", "rdx", "rbx", "rsp", "rbp", "rsi", "rdi",
       "r8", "r9", "r10", "r11", "r12", "r13", "r14", "r15"]
R32 = ["eax", "ecx", "edx", "ebx", "esp", "ebp", "esi", "edi",
       "r8d", "r9d", "r10d", "r11d", "r12d", "r13d", "r14d", "r15d"]
R16 = ["ax", "cx", "dx", "bx", "sp", "bp", "si", "di",
       "r8w", "r9w", "r10w", "r11w", "r12w", "r13w", "r14w", "r15w"]
R8L = ["al", "cl", "dl", "bl", "spl", "bpl", "sil", "dil",
       "r8b", "r9b", "r10b", "r11b", "r12b", "r13b", "r14b", "r15b"]
REGN = {n: i for i, n in enumerate(R64)}
ARGREGS = ["rdi", "rsi", "rdx", "rcx", "r8", "r9"]
RAX, RCX, RDX, RBX, RSP, RBP, RSI, RDI = range(8)
R8, R9, R10, R11, R12, R13, R14, R15 = range(8, 16)

def regno(name): return REGN[name]

def rname(reg, size):
    return {1: R8L, 2: R16, 4: R32, 8: R64}[size][reg]

# ---------------- token ----------------

Tok = namedtuple("Tok", "kind val line")

# ---------------- hata ----------------

class CErr(Exception):
    def __init__(self, msg, line):
        super().__init__(msg)
        self.msg = msg
        self.line = line

def die(msg):
    print(f"zera: hata: {msg}", file=sys.stderr)
    sys.exit(1)

def mask(bits): return (1 << bits) - 1

def fit_bits(v):
    for n in (8, 16, 32, 64):
        if v >= 0:
            if v < (1 << n): return n
        else:
            if -(1 << (n - 1)) <= v: return n
    return 64

# ---------------- AST ----------------

@dataclass
class Num: val: int; line: int
@dataclass
class Chr: val: int; line: int
@dataclass
class Str: data: bytes; line: int
@dataclass
class Bos: line: int
@dataclass
class Var: name: str; line: int
@dataclass
class Un: op: str; e: Any; line: int
@dataclass
class Bin: op: str; l: Any; r: Any; line: int
@dataclass
class Call: callee: Any; args: list; line: int
@dataclass
class Index: base: Any; idx: Any; line: int
@dataclass
class Member: base: Any; name: str; line: int
@dataclass
class PtrLoad: base: Any; bits: int; line: int
@dataclass
class ArrayLit: elems: list; line: int
@dataclass
class Cast: ty: tuple; e: Any; line: int
@dataclass
class SignCast: sign: str; e: Any; line: int
@dataclass
class TipLit: ty: tuple; line: int
@dataclass
class New: ty: tuple; count: Any; line: int

@dataclass
class Decl: name: str; ty: tuple; init: Any; line: int; access: str = "mahrem"; mod: str = ""
@dataclass
class Assign: target: Any; value: Any; line: int; access: str = "mahrem"; mod: str = ""
@dataclass
class If: cond: Any; then: list; els: Optional[list]; line: int
@dataclass
class Loop: body: list; line: int
@dataclass
class Break: line: int
@dataclass
class Continue: line: int
@dataclass
class Ret: value: Any; line: int
@dataclass
class ExprStmt: e: Any; line: int
@dataclass
class Birak: value: Any; line: int
@dataclass
class Unsafe: body: list; line: int

@dataclass
class FuncDef: retty: tuple; name: str; params: list; body: list; access: str; line: int; mod: str = ""
@dataclass
class StructDef: name: str; fields: list; line: int; mod: str = ""
@dataclass
class ConstDef: name: str; scopes: Optional[list]; val: int; line: int; mod: str = ""
@dataclass
class KumeDef: name: str; members: list; line: int; mod: str = ""

# ---------------- lexer ----------------

def tokenize(text, fname):
    toks = []
    i, n, line = 0, len(text), 1

    def err(msg): raise CErr(msg, line)

    while i < n:
        c = text[i]
        if c == "\n": line += 1; i += 1; continue
        if c in " \t\r": i += 1; continue
        if c == "-" and i + 1 < n and text[i + 1] == "-":
            while i < n and text[i] != "\n": i += 1
            continue
        if c.isdigit():
            if c == "0" and i + 1 < n and text[i + 1] in "xX":
                j = i + 2
                while j < n and text[j] in "0123456789abcdefABCDEF": j += 1
                if j == i + 2: err("geçersiz hex literal")
                toks.append(Tok("NUM", int(text[i + 2:j], 16), line)); i = j; continue
            if c == "0" and i + 1 < n and text[i + 1] in "bB":
                j = i + 2
                while j < n and text[j] in "01": j += 1
                if j == i + 2: err("geçersiz binary literal")
                toks.append(Tok("NUM", int(text[i + 2:j], 2), line)); i = j; continue
            j = i
            while j < n and text[j].isdigit(): j += 1
            toks.append(Tok("NUM", int(text[i:j]), line)); i = j; continue
        if c == '"':
            i += 1; buf = bytearray()
            while i < n and text[i] != '"':
                ch = text[i]
                if ch == "\n": err("string satır sonunda kapanmadı")
                if ch == "\\":
                    i += 1
                    if i >= n: err("string kapanmadı")
                    e = text[i]
                    m = {"n": "\n", "t": "\t", "r": "\r", "0": "\0", "\\": "\\", '"': '"'}
                    if e not in m: err(f"geçersiz kaçış: \\{e}")
                    buf += m[e].encode(); i += 1
                else:
                    buf += ch.encode("utf-8"); i += 1
            if i >= n: err("string kapanmadı")
            i += 1
            toks.append(Tok("STR", bytes(buf), line)); continue
        if c == "'":
            i += 1
            if i >= n: err("karakter literal kapanmadı")
            if text[i] == "\\":
                i += 1
                if i >= n: err("karakter literal kapanmadı")
                m = {"n": "\n", "t": "\t", "r": "\r", "0": "\0", "\\": "\\", "'": "'"}
                if text[i] not in m: err("geçersiz karakter kaçışı")
                ch = m[text[i]]; i += 1
            else:
                ch = text[i]; i += 1
            if i >= n or text[i] != "'": err("karakter literal '...' biçiminde olmalı")
            i += 1
            b = ch.encode("utf-8")
            if len(b) != 1: err("karakter literal tek byte olmalı (ASCII)")
            toks.append(Tok("CHR", b[0], line)); continue
        if c.isascii() and (c.isalpha() or c == "_"):
            j = i + 1
            while j < n and text[j].isascii() and (text[j].isalnum() or text[j] == "_"): j += 1
            w = text[i:j]
            if w in KEYWORDS: toks.append(Tok("KW", w, line))
            elif w in TYPE_WORDS: toks.append(Tok("TYPE", w, line))
            else: toks.append(Tok("ID", w, line))
            i = j; continue
        two = text[i:i + 2]
        if two in ("==", "!=", "<=", ">=", "//", "\\\\"):
            toks.append(Tok("OP", two, line)); i += 2; continue
        if c in "+-*/@\\#<>=.,()[]:;~":
            toks.append(Tok("OP", c, line)); i += 1; continue
        err(f"tanınmayan karakter: '{c}'")
    toks.append(Tok("EOF", None, line))
    return toks

# ---------------- parser ----------------

class Parser:
    def __init__(self, toks, fname, seen, tops, modname, root_dir=None):
        self.toks = toks; self.i = 0
        self.fname = fname; self.seen = seen
        self.tops = tops; self.modname = modname
        self.root_dir = root_dir if root_dir is not None else os.path.dirname(os.path.abspath(fname))

    def cur(self): return self.toks[self.i]
    def peek(self, k=1): return self.toks[min(self.i + k, len(self.toks) - 1)]
    def eat(self): t = self.toks[self.i]; self.i += 1; return t
    def at(self, kind, val=None):
        t = self.cur()
        return t.kind == kind and (val is None or t.val == val)
    def kw(self, w): return self.at("KW", w)
    def expect(self, kind, val=None):
        if not self.at(kind, val):
            t = self.cur()
            want = val if val is not None else kind
            got = "dosya sonu" if t.kind == "EOF" else t.val
            raise CErr(f"'{want}' bekleniyordu, '{got}' geldi", t.line)
        return self.eat()

    def parse_ptr_type(self, star_line):
        nt = self.cur()
        if nt.kind == "KW" and nt.val == "fonk":
            self.eat()
            retty = self.parse_type()
            if retty[0] == "s":
                raise CErr("fonksiyon pointer dönüş tipi bN ya da pointer olmalı", nt.line)
            self.expect("OP", "(")
            ptys = []
            if not self.at("OP", ")"):
                while True:
                    pty = self.parse_type()
                    if pty[0] == "s":
                        raise CErr("yapı değeri parametresi yok; *yapı kullanın", nt.line)
                    ptys.append(pty)
                    if self.at("OP", ","): self.eat(); continue
                    break
            self.expect("OP", ")")
            return ("pf", (retty, tuple(ptys)))
        if nt.kind == "TYPE":
            k, b = TYPE_WORDS[nt.val]
            if k == "k": raise CErr(f"'{nt.val}' bu prototipte yok", nt.line)
            self.eat(); return ("pb", b)
        if nt.kind == "ID":
            self.eat(); qn = nt.val
            if self.at("OP", "."):
                self.eat(); qn += "." + self.expect("ID").val
            return ("ps", qn)
        raise CErr("'*' sonrası tür bekleniyordu", star_line)

    def parse_type(self):
        t = self.cur()
        if t.kind == "OP" and t.val == "*":
            self.eat()
            return self.parse_ptr_type(t.line)
        if t.kind == "TYPE":
            k, b = TYPE_WORDS[t.val]
            if k == "k": raise CErr(f"'{t.val}' küsürat türü bu prototipte henüz yok", t.line)
            self.eat(); return ("b", b)
        if t.kind == "ID":
            self.eat(); qn = t.val
            if self.at("OP", "."):
                self.eat(); qn += "." + self.expect("ID").val
            return ("s", qn)
        raise CErr("tür bekleniyordu (bN, *bN, yapı adı, *yapı ya da *fonk)", t.line)

    def parse_program(self):
        while not self.at("EOF"):
            self.parse_top()

    def parse_top(self):
        t = self.cur()
        if self.kw("ekle"):
            ln = self.eat().line
            p = self.expect("STR")
            self.include(p.val.decode("utf-8"), ln)
            return
        if self.kw("sabit"):
            self.eat()
            name = self.expect("ID").val
            scopes = None
            if self.at("OP", "["):
                self.eat(); scopes = [self.expect("ID").val]
                while self.at("OP", ","):
                    self.eat(); scopes.append(self.expect("ID").val)
                self.expect("OP", "]")
            self.expect("OP", "=")
            val, ln = self.parse_const_value()
            self.tops.append(ConstDef(name, scopes, val, t.line, self.modname))
            return
        if self.kw("kume"):
            self.tops.append(self.parse_kume()); return
        access = "mahrem"
        if self.kw("umumi") or self.kw("mahrem"):
            access = self.eat().val
            t = self.cur()
        if self.kw("fonk"):
            self.tops.append(self.parse_fonk(access)); return
        if self.kw("yapi"):
            self.tops.append(self.parse_yapi()); return
        if self.at("ID") and self.peek().kind == "OP" and self.peek().val == ":":
            name = self.eat().val
            self.eat()
            ty = self.parse_type()
            init = None
            if self.at("OP", "="):
                self.eat(); init = self.parse_expr()
            self.tops.append(Decl(name, ty, init, t.line, access, self.modname)); return
        if self.at("ID"):
            e = self.parse_expr()
            if self.at("OP", "="):
                self.eat(); v = self.parse_expr()
                if not isinstance(e, Var):
                    raise CErr("geçersiz global atama hedefi", t.line)
                self.tops.append(Assign(e, v, t.line, access, self.modname)); return
            raise CErr("dosya seviyesinde ifade bulunamaz (yalnızca tanım/atama)", t.line)
        raise CErr(f"beklenmeyen öğe: '{t.val}'", t.line)

    def parse_kume(self):
        ln = self.expect("KW", "kume").line
        name = self.expect("ID").val
        members = []
        while not self.kw("son"):
            if self.at("EOF"): raise CErr("'son' bulunamadı", self.cur().line)
            m = self.expect("ID").val
            val = None
            if self.at("OP", "="):
                self.eat()
                if self.at("OP", "-"):
                    self.eat(); val = -self.expect("NUM").val
                else:
                    val = self.expect("NUM").val
            members.append((m, val))
        self.expect("KW", "son")
        if not members:
            raise CErr("kume en az bir üye almalı", ln)
        return KumeDef(name, members, ln, self.modname)

    def parse_const_value(self):
        t = self.cur()
        neg = False
        if self.at("OP", "-"):
            self.eat(); neg = True
        if self.at("NUM"):
            v = self.eat().val; return (-v if neg else v), t.line
        if self.at("CHR"):
            v = self.eat().val; return (-v if neg else v), t.line
        if self.kw("bos") and not neg:
            self.eat(); return 0, t.line
        raise CErr("sabit değeri sayısal literal olmalı", t.line)

    def include(self, name, ln):
        p = name if name.endswith(".zr") else name + ".zr"
        cur_dir = os.path.dirname(os.path.abspath(self.fname))
        cand = [
            os.path.join(cur_dir, p),
            os.path.join(self.root_dir, p),
            os.path.join(os.getcwd(), p),
        ]
        full = next((c for c in cand if os.path.isfile(c)), None)
        if full is None:
            raise CErr(f"ekle: dosya bulunamadı: '{name}.zr'", ln)
        real = os.path.realpath(full)
        if real in self.seen: return
        self.seen.add(real)
        with open(full, "r", encoding="utf-8") as f:
            text = f.read()
        sub = Parser(tokenize(text, full), full, self.seen, self.tops,
                     os.path.splitext(os.path.basename(full))[0], self.root_dir)
        sub.parse_program()

    def parse_fonk(self, access):
        ln = self.expect("KW", "fonk").line
        ty = self.parse_type()
        if ty[0] == "s":
            raise CErr("fonksiyon dönüş tipi bN ya da pointer olmalı", ln)
        name = self.expect("ID").val
        if name in INTRIN:
            raise CErr(f"'{name}' derleyici intrinsic'idir", ln)
        if name in SIGN_CASTS:
            raise CErr(f"'{name}' derleyici işaret cast'idir", ln)
        self.expect("OP", "(")
        params = []
        if not self.at("OP", ")"):
            while True:
                ids = [self.expect("ID").val]
                while self.at("OP", ","):
                    self.eat(); ids.append(self.expect("ID").val)
                self.expect("OP", ":")
                pty = self.parse_type()
                if pty[0] == "s":
                    raise CErr("yapı değeri parametresi yok; *yapı kullanın", ln)
                params += [(nm, pty) for nm in ids]
                if self.at("OP", ","): self.eat(); continue
                break
        self.expect("OP", ")")
        body = []
        while not (self.kw("son") or self.kw("yoksa") or self.at("EOF")):
            body.append(self.parse_stmt())
        if self.kw("yoksa"):
            raise CErr("fonksiyon gövdesinde 'yoksa' beklenmiyordu", self.cur().line)
        self.expect("KW", "son")
        return FuncDef(ty, name, params, body, access, ln, self.modname)

    def parse_yapi(self):
        ln = self.expect("KW", "yapi").line
        name = self.expect("ID").val
        fields = []
        while not self.kw("son"):
            if self.at("EOF"): raise CErr("'son' bulunamadı", self.cur().line)
            fn = self.expect("ID").val
            self.expect("OP", ":")
            fty = self.parse_type()
            if fty[0] == "s":
                raise CErr("yapı alanı bN, *bN, *yapı ya da *fonk olmalı", ln)
            fields.append((fn, fty))
        self.expect("KW", "son")
        if not fields:
            raise CErr("yapı en az bir alan almalı", ln)
        return StructDef(name, fields, ln, self.modname)

    def parse_stmt(self):
        t = self.cur()
        if self.kw("eger"):
            ln = self.eat().line
            cond = self.parse_expr()
            then = []
            while not (self.kw("son") or self.kw("yoksa")):
                if self.at("EOF"): raise CErr("'son' bulunamadı", t.line)
                then.append(self.parse_stmt())
            els = None
            if self.kw("yoksa"):
                self.eat(); els = []
                while not self.kw("son"):
                    if self.at("EOF"): raise CErr("'son' bulunamadı", t.line)
                    els.append(self.parse_stmt())
            self.expect("KW", "son")
            return If(cond, then, els, ln)
        if self.kw("dongu"):
            ln = self.eat().line
            body = []
            while not self.kw("son"):
                if self.at("EOF"): raise CErr("'son' bulunamadı", t.line)
                body.append(self.parse_stmt())
            self.expect("KW", "son")
            return Loop(body, ln)
        if self.kw("kir"):
            return Break(self.eat().line)
        if self.kw("devam"):
            return Continue(self.eat().line)
        if self.kw("dondur"):
            ln = self.eat().line
            return Ret(self.parse_expr(), ln)
        if self.kw("birak"):
            ln = self.eat().line
            return Birak(self.parse_expr(), ln)
        if self.kw("unsafe"):
            ln = self.eat().line
            body = []
            while not self.kw("son"):
                if self.at("EOF"): raise CErr("'son' bulunamadı", t.line)
                body.append(self.parse_stmt())
            self.expect("KW", "son")
            return Unsafe(body, ln)
        if self.kw("sabit") or self.kw("kume"):
            raise CErr("'sabit' ve 'kume' yalnızca dosya seviyesinde kullanılır", t.line)
        if self.at("ID") and self.peek().kind == "OP" and self.peek().val == ":":
            name = self.eat().val
            self.eat()
            ty = self.parse_type()
            init = None
            if self.at("OP", "="):
                self.eat(); init = self.parse_expr()
            return Decl(name, ty, init, t.line)
        e = self.parse_expr()
        if self.at("OP", "="):
            ln = self.eat().line
            v = self.parse_expr()
            return Assign(e, v, ln)
        return ExprStmt(e, t.line)

    def parse_expr(self): return self.parse_or()

    def parse_or(self):
        e = self.parse_and()
        while self.kw("veya"):
            ln = self.eat().line; e = Bin("veya", e, self.parse_and(), ln)
        return e

    def parse_and(self):
        e = self.parse_cmp()
        while self.kw("ve"):
            ln = self.eat().line; e = Bin("ve", e, self.parse_cmp(), ln)
        return e

    def parse_cmp(self):
        e = self.parse_bit()
        t = self.cur()
        if t.kind == "OP" and t.val in ("==", "!=", "<", ">", "<=", ">="):
            self.eat(); e = Bin(t.val, e, self.parse_bit(), t.line)
        return e

    def parse_bit(self):
        e = self.parse_shift()
        while True:
            t = self.cur()
            if t.kind == "OP" and t.val in ("@", "\\", "#"):
                self.eat(); e = Bin(t.val, e, self.parse_shift(), t.line)
            else:
                return e

    def parse_shift(self):
        e = self.parse_add()
        while True:
            t = self.cur()
            if t.kind == "OP" and t.val in ("//", "\\\\"):
                self.eat(); e = Bin(t.val, e, self.parse_add(), t.line)
            else:
                return e

    def parse_add(self):
        e = self.parse_mul()
        while True:
            t = self.cur()
            if t.kind == "OP" and t.val in ("+", "-"):
                self.eat(); e = Bin(t.val, e, self.parse_mul(), t.line)
            else:
                return e

    def parse_mul(self):
        e = self.parse_unary()
        while True:
            t = self.cur()
            if t.kind == "OP" and t.val in ("*", "/", ";"):
                self.eat(); e = Bin(t.val, e, self.parse_unary(), t.line)
            else:
                return e

    def parse_unary(self):
        t = self.cur()
        if self.kw("degil"):
            self.eat(); return Un("degil", self.parse_unary(), t.line)
        if t.kind == "OP" and t.val == "-":
            self.eat(); return Un("-", self.parse_unary(), t.line)
        if t.kind == "OP" and t.val == "~":
            self.eat(); return Un("~", self.parse_unary(), t.line)
        return self.parse_postfix()

    def parse_postfix(self):
        e = self.parse_primary()
        while True:
            t = self.cur()
            if t.kind == "OP" and t.val == ".":
                self.eat()
                nt = self.cur()
                if nt.kind == "TYPE":
                    k, bits = TYPE_WORDS[nt.val]
                    if k == "k":
                        raise CErr("p.kN erişimi prototipte desteklenmiyor", nt.line)
                    self.eat(); e = PtrLoad(e, bits, nt.line)
                elif nt.kind == "ID":
                    self.eat(); e = Member(e, nt.val, nt.line)
                else:
                    raise CErr("'.' sonrası alan adı ya da bN bekleniyordu", nt.line)
            elif t.kind == "OP" and t.val == "[":
                self.eat(); idx = self.parse_expr(); self.expect("OP", "]")
                e = Index(e, idx, t.line)
            elif t.kind == "OP" and t.val == "(":
                self.eat(); args = []
                if not self.at("OP", ")"):
                    args.append(self.parse_expr())
                    while self.at("OP", ","):
                        self.eat(); args.append(self.parse_expr())
                self.expect("OP", ")")
                e = Call(e, args, t.line)
            else:
                return e

    def parse_primary(self):
        t = self.cur()
        if t.kind == "NUM": self.eat(); return Num(t.val, t.line)
        if t.kind == "CHR": self.eat(); return Chr(t.val, t.line)
        if t.kind == "STR": self.eat(); return Str(t.val, t.line)
        if self.kw("bos"): self.eat(); return Bos(t.line)
        if self.kw("yeni"):
            self.eat()
            nt = self.cur()
            if nt.kind == "TYPE":
                k, b = TYPE_WORDS[nt.val]
                if k == "k": raise CErr("kN için yeni yok", nt.line)
                self.eat(); ty = ("b", b)
            elif nt.kind == "ID":
                self.eat(); qn = nt.val
                if self.at("OP", "."):
                    self.eat(); qn += "." + self.expect("ID").val
                ty = ("s", qn)
            else:
                raise CErr("yeni sonrası tür bekleniyordu", t.line)
            count = None
            if self.at("OP", "["):
                self.eat(); count = self.parse_expr(); self.expect("OP", "]")
            return New(ty, count, t.line)
        if t.kind == "TYPE":
            k, b = TYPE_WORDS[t.val]
            if k == "k": raise CErr(f"'{t.val}' bu prototipte yok", t.line)
            self.eat()
            if self.at("OP", "("):
                self.eat(); e = self.parse_expr(); self.expect("OP", ")")
                return Cast(("b", b), e, t.line)
            return TipLit(("b", b), t.line)
        if t.kind == "OP" and t.val == "*":
            self.eat()
            ty = self.parse_ptr_type(t.line)
            if self.at("OP", "("):
                self.eat(); e = self.parse_expr(); self.expect("OP", ")")
                return Cast(ty, e, t.line)
            return TipLit(ty, t.line)
        if t.kind == "ID":
            if t.val in SIGN_CASTS and self.peek().kind == "OP" and self.peek().val == "(":
                sign = "s" if t.val == "i" else "u"
                self.eat(); self.eat()
                e = self.parse_expr()
                self.expect("OP", ")")
                return SignCast(sign, e, t.line)
            self.eat()
            return Var(t.val, t.line)
        if t.kind == "OP" and t.val == "(":
            self.eat(); e = self.parse_expr(); self.expect("OP", ")"); return e
        if t.kind == "OP" and t.val == "[":
            self.eat(); elems = []
            if not self.at("OP", "]"):
                elems.append(self.parse_expr())
                while self.at("OP", ","):
                    self.eat(); elems.append(self.parse_expr())
            self.expect("OP", "]")
            return ArrayLit(elems, t.line)
        raise CErr(f"ifade bekleniyordu, '{t.val}' geldi", t.line)

# ---------------- struct ----------------

class StructInfo:
    def __init__(self, name, fields):
        self.name = name; self.fields = {}; self.size = 0; self.align = 1
        off, maxa = 0, 1
        for fn, fty in fields:
            if fty[0] == "b":
                sz, a = fty[1] // 8, fty[1] // 8
                fspec = ("b", fty[1], None)
            elif fty[0] == "pb":
                sz, a = 8, 8
                fspec = ("p", 64, ("b", fty[1]))
            elif fty[0] == "ps":
                sz, a = 8, 8
                fspec = ("p", 64, ("s", fty[1]))
            else:
                sz, a = 8, 8
                fspec = ("p", 64, ("f", fty[1]))
            off = (off + a - 1) // a * a
            self.fields[fn] = (off, fspec)
            off += sz; maxa = max(maxa, a)
        self.align = maxa
        self.size = max((off + maxa - 1) // maxa * maxa, maxa)

# ================= x86-64 ENCODER =================

def p32(v):
    if 0 <= v <= 0xFFFFFFFF:
        return struct.pack("<I", v)
    return struct.pack("<i", v)

def p64(v): return struct.pack("<Q", v & 0xFFFFFFFFFFFFFFFF)

def rex(w, r, b, force=False, x=0):
    v = 0x40 | (w << 3) | (r << 2) | (x << 1) | b
    return bytes([v]) if (v != 0x40 or force) else b""

def mrm(mod, reg, rm): return bytes([(mod << 6) | (reg << 3) | rm])

def mod_disp(base, disp):
    """[base+disp] -> (mod, disp baytları, SIB ya da None)"""
    if base == RSP:
        sib = bytes([0x24])
        if disp == 0: return 0, b"", sib
        if -128 <= disp <= 127: return 1, bytes([disp & 0xFF]), sib
        return 2, p32(disp), sib
    if disp == 0 and base != RBP:
        return 0, b"", None
    if -128 <= disp <= 127:
        return 1, bytes([disp & 0xFF]), None
    return 2, p32(disp), None

ALU = {"add": 0x01, "or": 0x09, "and": 0x21, "xor": 0x31, "sub": 0x29, "cmp": 0x39}
JCC = {"z": 0x84, "nz": 0x85, "b": 0x82, "a": 0x87, "be": 0x86, "ae": 0x83,
       "l": 0x8C, "g": 0x8F, "le": 0x8E, "ge": 0x8D}
SETCC = {"z": 0x94, "nz": 0x95, "b": 0x92, "a": 0x97, "be": 0x96, "ae": 0x93,
         "l": 0x9C, "g": 0x9F, "le": 0x9E, "ge": 0x9D}

def enc(op):
    """bytes döner; reloc gerektiriyorsa (bytes, hedef) döner."""
    k = op[0]
    if k == "mov_i":
        r, imm = op[1], op[2]
        if -2**31 <= imm < 2**31:
            return rex(1, 0, r >> 3) + b"\xC7" + mrm(3, 0, r & 7) + p32(imm)
        return rex(1, 0, r >> 3) + bytes([0xB8 + (r & 7)]) + p64(imm)
    if k == "mov32_i":
        r, imm = op[1], op[2]
        pre = bytes([0x41]) if r >> 3 else b""
        return pre + bytes([0xB8 + (r & 7)]) + p32(imm)
    if k == "mov_eax_i":
        return bytes([0xB8]) + p32(op[1])
    if k == "movrr":
        d, s = op[1], op[2]
        return rex(1, s >> 3, d >> 3) + b"\x89" + mrm(3, s & 7, d & 7)
    if k == "mov32_rr":
        d, s = op[1], op[2]
        return rex(0, s >> 3, d >> 3) + b"\x89" + mrm(3, s & 7, d & 7)
    if k == "ldr":
        size, d, b, dp = op[1], op[2], op[3], op[4]
        pre = b"\x66" if size == 2 else b""
        opc = 0x8A if size == 1 else 0x8B
        force = (size == 1 and 4 <= d <= 7)
        mod, dby, sib = mod_disp(b, dp)
        return pre + rex(size == 8, d >> 3, b >> 3, force) + bytes([opc]) \
               + mrm(mod, d & 7, b & 7) + (sib or b"") + dby
    if k == "str":
        size, b, dp, s = op[1], op[2], op[3], op[4]
        pre = b"\x66" if size == 2 else b""
        opc = 0x88 if size == 1 else 0x89
        force = (size == 1 and 4 <= s <= 7)
        mod, dby, sib = mod_disp(b, dp)
        return pre + rex(size == 8, s >> 3, b >> 3, force) + bytes([opc]) \
               + mrm(mod, s & 7, b & 7) + (sib or b"") + dby
    if k == "str_i":
        size, b, dp, imm = op[1], op[2], op[3], op[4]
        mod, dby, sib = mod_disp(b, dp)
        if size == 1:
            return rex(0, 0, b >> 3) + b"\xC6" + mrm(mod, 0, b & 7) + (sib or b"") + dby + bytes([imm & 0xFF])
        if size == 2:
            return b"\x66" + rex(0, 0, b >> 3) + b"\xC7" + mrm(mod, 0, b & 7) \
                   + (sib or b"") + dby + struct.pack("<H", imm & 0xFFFF)
        return rex(size == 8, 0, b >> 3) + b"\xC7" + mrm(mod, 0, b & 7) \
               + (sib or b"") + dby + p32(imm)
    if k in ("ldzx8", "ldzx16"):
        d, b, dp = op[1], op[2], op[3]
        opc = 0xB6 if k == "ldzx8" else 0xB7
        mod, dby, sib = mod_disp(b, dp)
        return rex(0, d >> 3, b >> 3) + b"\x0F" + bytes([opc]) \
               + mrm(mod, d & 7, b & 7) + (sib or b"") + dby
    if k == "movzx16_r":
        return b"\x0F\xB7\xC0"
    if k == "movsx8":
        return b"\x48\x0F\xBE\xC0"
    if k == "movsx16":
        return b"\x48\x0F\xBF\xC0"
    if k == "movsx32":
        return b"\x48\x63\xC0"
    if k == "ldmm":
        size = op[1]
        if size == 1: return b"\x0F\xB6\x00"
        if size == 2: return b"\x66\x0F\xB7\x00"
        if size == 4: return b"\x8B\x00"
        return b"\x48\x8B\x00"
    if k == "ldg":
        size, d, sym = op[1], op[2], op[3]
        if size == 1:
            code = rex(0, d >> 3, 0) + b"\x0F\xB6" + mrm(0, d & 7, 5)
        elif size == 2:
            code = b"\x66" + rex(0, d >> 3, 0) + b"\x0F\xB7" + mrm(0, d & 7, 5)
        elif size == 4:
            code = rex(0, d >> 3, 0) + b"\x8B" + mrm(0, d & 7, 5)
        else:
            code = rex(1, d >> 3, 0) + b"\x8B" + mrm(0, d & 7, 5)
        return code + b"\x00\x00\x00\x00", sym
    if k == "stg":
        size, s, sym = op[1], op[2], op[3]
        opc = 0x88 if size == 1 else 0x89
        pre = b"\x66" if size == 2 else b""
        force = (size == 1 and 4 <= s <= 7)
        code = pre + rex(size == 8, s >> 3, 0, force) + bytes([opc]) + mrm(0, s & 7, 5)
        return code + b"\x00\x00\x00\x00", sym
    if k == "cmpg":
        r, sym = op[1], op[2]
        return rex(1, r >> 3, 0) + b"\x3B" + mrm(0, r & 7, 5) + b"\x00\x00\x00\x00", sym
    if k == "lea_rel":
        d, sym = op[1], op[2]
        return rex(1, d >> 3, 0) + b"\x8D" + mrm(0, d & 7, 5) + b"\x00\x00\x00\x00", sym
    if k == "lea_b":
        d, b, dp = op[1], op[2], op[3]
        mod, dby, sib = mod_disp(b, dp)
        return rex(1, d >> 3, b >> 3) + b"\x8D" + mrm(mod, d & 7, b & 7) + (sib or b"") + dby
    if k == "lea_rr":
        d, b, i = op[1], op[2], op[3]
        if (b & 7) == RBP:
            return rex(1, d >> 3, b >> 3, x=i >> 3) + b"\x8D" + mrm(1, d & 7, 4) \
                   + bytes([(i & 7) << 3 | (b & 7)]) + b"\x00"
        return rex(1, d >> 3, b >> 3, x=i >> 3) + b"\x8D" + mrm(0, d & 7, 4) \
               + bytes([(i & 7) << 3 | (b & 7)])
    if k == "add_rm":
        r, b, dp = op[1], op[2], op[3]
        mod, dby, sib = mod_disp(b, dp)
        return rex(1, r >> 3, b >> 3) + b"\x03" + mrm(mod, r & 7, b & 7) + (sib or b"") + dby
    if k == "alu_rr":
        n, d, s = op[1], op[2], op[3]
        return rex(1, s >> 3, d >> 3) + bytes([ALU[n]]) + mrm(3, s & 7, d & 7)
    if k == "alu_i32":
        n, r, imm = op[1], op[2], op[3]
        return rex(0, 0, r >> 3) + b"\x81" + mrm(3, ALU[n] >> 3, r & 7) + struct.pack("<I", imm & 0xFFFFFFFF)
    if k == "alu_i":
        n, r, imm = op[1], op[2], op[3]
        return rex(1, 0, r >> 3) + b"\x81" + mrm(3, ALU[n] >> 3, r & 7) + p32(imm)
    if k == "imul_rr":
        d, s = op[1], op[2]
        return rex(1, d >> 3, s >> 3) + b"\x0F\xAF" + mrm(3, d & 7, s & 7)
    if k == "imul_i":
        r, imm = op[1], op[2]
        return rex(1, r >> 3, r >> 3) + b"\x69" + mrm(3, r & 7, r & 7) + p32(imm)
    if k == "neg_r":
        r = op[1]
        return rex(1, 0, r >> 3) + b"\xF7" + mrm(3, 3, r & 7)
    if k == "not_r":
        r = op[1]
        return rex(1, 0, r >> 3) + b"\xF7" + mrm(3, 2, r & 7)
    if k == "cqo":
        return b"\x48\x99"
    if k == "div_r":
        r = op[1]
        return rex(1, 0, r >> 3) + b"\xF7" + mrm(3, 6, r & 7)
    if k == "idiv_r":
        r = op[1]
        return rex(1, 0, r >> 3) + b"\xF7" + mrm(3, 7, r & 7)
    if k == "shl_cl":
        r = op[1]
        return rex(1, 0, r >> 3) + b"\xD3" + mrm(3, 4, r & 7)
    if k == "shr_cl":
        r = op[1]
        return rex(1, 0, r >> 3) + b"\xD3" + mrm(3, 5, r & 7)
    if k == "sar_cl":
        r = op[1]
        return rex(1, 0, r >> 3) + b"\xD3" + mrm(3, 7, r & 7)
    if k == "test_r":
        r = op[1]
        return rex(1, r >> 3, r >> 3) + b"\x85" + mrm(3, r & 7, r & 7)
    if k == "xor32":
        a, b = op[1], op[2]
        return rex(0, b >> 3, a >> 3) + b"\x31" + mrm(3, b & 7, a & 7)
    if k == "setcc":
        return b"\x0F" + bytes([SETCC[op[1]]]) + b"\xC0"
    if k == "movzx_eax_al":
        return b"\x0F\xB6\xC0"
    if k == "push_r":
        r = op[1]
        return (bytes([0x41]) if r >> 3 else b"") + bytes([0x50 + (r & 7)])
    if k == "pop_r":
        r = op[1]
        return (bytes([0x41]) if r >> 3 else b"") + bytes([0x58 + (r & 7)])
    if k == "jmp_l":
        return b"\xE9" + b"\x00\x00\x00\x00", op[1]
    if k == "jcc_l":
        cc, l = op[1], op[2]
        return b"\x0F" + bytes([JCC[cc]]) + b"\x00\x00\x00\x00", l
    if k == "call_f":
        return b"\xE8" + b"\x00\x00\x00\x00", op[1]
    if k == "call_r":
        r = op[1]
        return (bytes([0x41]) if r >> 3 else b"") + b"\xFF" + mrm(3, 2, r & 7)
    if k == "ret": return b"\xC3"
    if k == "leave": return b"\xC9"
    if k == "syscall": return b"\x0F\x05"
    raise CErr(f"encoder: bilinmeyen op {k}", 0)

# ================= op-akışı → NASM metni (+a) =================

def fdisp(d):
    if d == 0: return ""
    if d > 0: return f"+{d}"
    return str(d)

def txt_op(op):
    k = op[0]
    if k == "mov_i":        return f"mov {R64[op[1]]}, {op[2]}"
    if k == "mov32_i":      return f"mov {R32[op[1]]}, {op[2]}"
    if k == "mov_eax_i":    return f"mov eax, {op[1]}"
    if k == "movrr":        return f"mov {R64[op[1]]}, {R64[op[2]]}"
    if k == "mov32_rr":     return f"mov {R32[op[1]]}, {R32[op[2]]}"
    if k == "ldr":          return f"mov {rname(op[2], op[1])}, [{R64[op[3]]}{fdisp(op[4])}]"
    if k == "str":          return f"mov [{R64[op[2]]}{fdisp(op[3])}], {rname(op[4], op[1])}"
    if k == "str_i":
        szname = {1: "byte", 2: "word", 4: "dword", 8: "qword"}[op[1]]
        return f"mov {szname} [{R64[op[2]]}{fdisp(op[3])}], {op[4]}"
    if k == "ldzx8":        return f"movzx {R32[op[1]]}, byte [{R64[op[2]]}{fdisp(op[3])}]"
    if k == "ldzx16":       return f"movzx {R32[op[1]]}, word [{R64[op[2]]}{fdisp(op[3])}]"
    if k == "movzx16_r":    return "movzx eax, ax"
    if k == "movsx8":       return "movsx rax, al"
    if k == "movsx16":      return "movsx rax, ax"
    if k == "movsx32":      return "movsxd rax, eax"
    if k == "ldmm":         return {1: "movzx eax, byte [rax]", 2: "movzx eax, word [rax]",
                                    4: "mov eax, [rax]", 8: "mov rax, [rax]"}[op[1]]
    if k == "ldg":
        s = op[1]
        if s == 1: return f"movzx {R32[op[2]]}, byte [rel {op[3]}]"
        if s == 2: return f"movzx {R32[op[2]]}, word [rel {op[3]}]"
        if s == 4: return f"mov {R32[op[2]]}, [rel {op[3]}]"
        return f"mov {R64[op[2]]}, [rel {op[3]}]"
    if k == "stg":          return f"mov [rel {op[3]}], {rname(op[2], op[1])}"
    if k == "cmpg":         return f"cmp {R64[op[1]]}, [rel {op[2]}]"
    if k == "lea_rel":      return f"lea {R64[op[1]]}, [rel {op[2]}]"
    if k == "lea_b":        return f"lea {R64[op[1]]}, [{R64[op[2]]}{fdisp(op[3])}]"
    if k == "lea_rr":       return f"lea {R64[op[1]]}, [{R64[op[2]]}+{R64[op[3]]}]"
    if k == "add_rm":       return f"add {R64[op[1]]}, [{R64[op[2]]}{fdisp(op[3])}]"
    if k == "alu_rr":       return f"{op[1]} {R64[op[2]]}, {R64[op[3]]}"
    if k == "alu_i":        return f"{op[1]} {R64[op[2]]}, {op[3]}"
    if k == "imul_rr":      return f"imul {R64[op[1]]}, {R64[op[2]]}"
    if k == "alu_i32":      return f"{op[1]} {R32[op[2]]}, {op[3]}"
    if k == "imul_i":       return f"imul {R64[op[1]]}, {op[2]}"
    if k == "neg_r":        return f"neg {R64[op[1]]}"
    if k == "not_r":        return f"not {R64[op[1]]}"
    if k == "cqo":          return "cqo"
    if k == "div_r":        return f"div {R64[op[1]]}"
    if k == "idiv_r":       return f"idiv {R64[op[1]]}"
    if k == "shl_cl":       return f"shl {R64[op[1]]}, cl"
    if k == "shr_cl":       return f"shr {R64[op[1]]}, cl"
    if k == "sar_cl":       return f"sar {R64[op[1]]}, cl"
    if k == "test_r":       return f"test {R64[op[1]]}, {R64[op[1]]}"
    if k == "xor32":        return f"xor {R32[op[1]]}, {R32[op[2]]}"
    if k == "setcc":        return f"set{op[1]} al"
    if k == "movzx_eax_al": return "movzx eax, al"
    if k == "push_r":       return f"push {R64[op[1]]}"
    if k == "pop_r":        return f"pop {R64[op[1]]}"
    if k == "jmp_l":        return f"jmp {op[1]}"
    if k == "jcc_l":        return f"j{op[1]} {op[2]}"
    if k == "call_f":       return f"call {op[1]}"
    if k == "call_r":       return f"call {R64[op[1]]}"
    if k == "ret":          return "ret"
    if k == "leave":        return "leave"
    if k == "syscall":      return "syscall"
    return None

# ================= ELF64 YAZICI =================

ELF_MAGIC = b"\x7fELF" + bytes([2, 1, 1, 0]) + b"\x00" * 8
ET_EXEC, EM_X86_64, EV_CURRENT = 2, 62, 1
PT_LOAD, PF_X, PF_W, PF_R = 1, 1, 2, 4
BASE_VADDR = 0x400000
HDRSZ = 64 + 56 * 2
PAGE = 0x1000

def phdr(t, flags, off, vaddr, filesz, memsz):
    return struct.pack("<IIQQQQQQ", t, flags, off, vaddr, vaddr, filesz, memsz, PAGE)

def build_elf(text, data, entry_off):
    hdrsz = 64 + 56 * (2 if data else 1)
    d = (hdrsz + len(text) + PAGE - 1) & ~(PAGE - 1) if data else 0
    entry = BASE_VADDR + hdrsz + entry_off
    ehdr = struct.pack("<16sHHIQQQIHHHHHH", ELF_MAGIC, ET_EXEC, EM_X86_64,
                       EV_CURRENT, entry, 64, 0, 0, 64, 56,
                       2 if data else 1, 64, 0, 0)
    out = bytearray()
    out += ehdr
    out += phdr(PT_LOAD, PF_R | PF_X, 0, BASE_VADDR, hdrsz + len(text), hdrsz + len(text))
    if data:
        out += phdr(PT_LOAD, PF_R | PF_W, d, BASE_VADDR + d, len(data), len(data))
    out += text
    if data:
        out += b"\x00" * (d - len(out))
        out += data
    return bytes(out), d, BASE_VADDR + hdrsz

# ---------------- codegen ----------------

FuncInfo = namedtuple("FuncInfo", "retty params access mod name")

def zsym(mod, name): return f"zera_{mod}__{name}"
def gsym(mod, name): return f"zera_g_{mod}__{name}"

class CodeGen:
    def __init__(self, mode, srcpath):
        self.mode = mode
        self.src = os.path.basename(srcpath)
        self.items = []; self.ditems = []
        self.consts = {}; self.structs = {}; self.funcs = {}; self.globals = {}
        self.scopes = []; self.curfunc = None; self.curmod = ""
        self.loops = []; self.nlabel = 0; self.nstr = 0; self.frame = 0
        self.uses_heap = False; self.entry = None

    def X(self, *op): self.items.append(op)
    def fsym(self, name): self.items.append(("fsym", name))
    def lbl(self, name): self.items.append(("lbl", name))
    def cmt(self, text):
        if self.mode == "k": self.items.append(("cmt", text))

    def newlbl(self):
        self.nlabel += 1
        return self.nlabel

    def push_scope(self):
        self.scopes.append({})

    def pop_scope(self):
        self.scopes.pop()

    def lookup_local(self, name):
        for sc in reversed(self.scopes):
            if name in sc:
                return sc[name]
        return None

    def alloc(self, size=8):
        size = max(8, (size + 7) // 8 * 8)
        self.frame += size
        return self.frame

    def add_str(self, data: bytes):
        self.nstr += 1
        sym = f"zera_str{self.nstr}"
        nul_data = data + b"\x00"
        bs = ",".join(str(b) for b in nul_data)
        self.ditems.append((sym, nul_data, f"{sym}: db {bs}"))
        return sym, len(data)

    def op_ld_local(self, off, bits):
        if bits == 8:    self.X("ldzx8", RAX, RBP, -off)
        elif bits == 16: self.X("ldzx16", RAX, RBP, -off)
        elif bits == 32: self.X("ldr", 4, RAX, RBP, -off)
        else:            self.X("ldr", 8, RAX, RBP, -off)

    def op_ld_global(self, sym, bits):
        self.X("ldg", bits // 8, RAX, sym)

    def key(self, name):
        return name if "." in name else f"{self.curmod}.{name}"

    def r_func(self, name, line):
        k = self.key(name)
        f = self.funcs.get(k)
        if f is None: return None, k
        if f.access != "umumi" and f.mod != self.curmod:
            raise CErr(f"'{k}' mahrem; yalnızca '{f.mod}' içinde kullanılabilir", line)
        return f, k

    def r_global(self, name, line):
        g = self.globals.get(self.key(name))
        if g is not None and g["access"] != "umumi" and g["mod"] != self.curmod:
            raise CErr(f"'{self.key(name)}' mahrem; dışarıdan erişilemez", line)
        return g

    def r_const(self, name):
        return self.consts.get(self.key(name))

    def resolve_struct(self, qn, line):
        st = self.structs.get(self.key(qn))
        if st is not None: return st
        hits = [s for k, s in self.structs.items() if k.endswith("." + qn)]
        if len(hits) == 1: return hits[0]
        if len(hits) > 1:
            raise CErr(f"'{qn}' birden fazla modülde tanımlı; 'modul.{qn}' yazın", line)
        raise CErr(f"tanımsız yapı: '{qn}'", line)

    def ptr_from_ty(self, ty, line):
        if ty[0] == "pb":
            return ("b", ty[1])
        if ty[0] == "ps":
            self.resolve_struct(ty[1], line)
            return ("s", ty[1])
        if ty[0] == "pf":
            return ("f", ty[1])
        return None

    def ptr_stride(self, ptr, line):
        if ptr[0] == "b":
            return ptr[1] // 8
        if ptr[0] == "s":
            return self.resolve_struct(ptr[1], line).size
        raise CErr("fonksiyon pointer'ı üzerinde aritmetik yapılamaz", line)

    def check_fresh(self, key, line):
        if key in self.consts or key in self.funcs or key in self.globals or key in self.structs:
            raise CErr(f"'{key}' zaten tanımlı", line)

    def ret_bits(self, retty): return retty[1] if retty[0] == "b" else 64
    def ret_ptr(self, retty):
        if retty[0] == "pb": return ("b", retty[1])
        if retty[0] == "ps": return ("s", retty[1])
        if retty[0] == "pf": return ("f", retty[1])
        return None

    def generate(self, tops):
        for n in tops:
            if isinstance(n, StructDef):
                k = f"{n.mod}.{n.name}"
                self.check_fresh(k, n.line)
                self.structs[k] = StructInfo(n.name, n.fields)
            elif isinstance(n, ConstDef):
                k = f"{n.mod}.{n.name}"
                self.check_fresh(k, n.line)
                self.consts[k] = {"val": n.val, "bits": fit_bits(n.val), "scopes": n.scopes}
            elif isinstance(n, KumeDef):
                c = 0
                for m, v in n.members:
                    val = v if v is not None else c
                    c = val + 1
                    for k in (f"{n.mod}.{m}", f"{n.name}.{m}"):
                        self.check_fresh(k, n.line)
                        self.consts[k] = {"val": val, "bits": fit_bits(val), "scopes": None}
            elif isinstance(n, FuncDef):
                k = f"{n.mod}.{n.name}"
                self.check_fresh(k, n.line)
                self.funcs[k] = FuncInfo(n.retty, tuple(n.params), n.access, n.mod, n.name)
                if n.name == "ana":
                    if self.entry is not None:
                        raise CErr("'ana' fonksiyonu birden fazla modülde tanımlı", n.line)
                    self.entry = (n.mod, n.name)
            elif isinstance(n, (Decl, Assign)):
                self.reg_global(n)
        if self.entry is None:
            raise CErr("giriş fonksiyonu 'ana' tanımlı değil", 1)
        for n in tops:
            if isinstance(n, FuncDef):
                self.gen_func(n)
        self.fsym("_start")
        self.X("call_f", zsym(*self.entry))
        self.X("movrr", RDI, RAX)
        self.X("mov_i", RAX, 60)
        self.X("syscall")
        if self.uses_heap:
            self.emit_heap()

    def const_int(self, e, ln):
        if isinstance(e, Num): return e.val
        if isinstance(e, Chr): return e.val
        if isinstance(e, Bos): return 0
        if isinstance(e, Un) and e.op == "-" and isinstance(e.e, Num): return -e.e.val
        raise CErr("global başlangıç değeri sabit olmalı", ln)

    def reg_global(self, node):
        if isinstance(node, Decl):
            name, ty, init, ln, acc = node.name, node.ty, node.init, node.line, node.access
        else:
            t = node.target
            if not isinstance(t, Var):
                raise CErr("global atama hedefi değişken olmalı", node.line)
            name, ty, init, ln, acc = t.name, None, node.value, node.line, node.access
        mod = node.mod
        k = f"{mod}.{name}"
        self.check_fresh(k, ln)
        sym = gsym(mod, name)
        DWM = {8: "db", 16: "dw", 32: "dd", 64: "dq"}
        FMT = {8: "<B", 16: "<H", 32: "<I", 64: "<Q"}
        if ty is not None:
            if ty[0] == "s":
                raise CErr("genel kapsamda yapı değeri yok; *yapı kullanın", ln)
            if ty[0] in ("pb", "ps", "pf"):
                val = self.const_int(init, ln) if init is not None else 0
                v = val & mask(64)
                self.ditems.append((sym, struct.pack("<Q", v), f"{sym}: dq {v}"))
                ptr = self.ptr_from_ty(ty, ln)
                self.globals[k] = {"kind": "p", "ptr": ptr, "bits": 64, "sym": sym,
                                   "access": acc, "mod": mod, "global": True}
                return
            bits = ty[1]
            val = self.const_int(init, ln) if init is not None else 0
            v = val & mask(bits)
            self.ditems.append((sym, struct.pack(FMT[bits], v), f"{sym}: {DWM[bits]} {v}"))
            self.globals[k] = {"kind": "b", "bits": bits, "sym": sym,
                               "access": acc, "mod": mod, "global": True}
            return
        if isinstance(init, Str):
            s, lnth = self.add_str(init.data)
            self.ditems.append((f"{sym}_ptr", ("ptr", s), f"{sym}_ptr: dq {s}"))
            self.ditems.append((f"{sym}_len", struct.pack("<Q", lnth), f"{sym}_len: dq {lnth}"))
            self.globals[k] = {"kind": "str", "sym": f"{sym}_ptr",
                               "sym2": f"{sym}_len", "access": acc, "mod": mod, "global": True}
            return
        if isinstance(init, ArrayLit):
            if not all(isinstance(el, (Num, Chr)) for el in init.elems):
                raise CErr("global dizi elemanları sabit olmalı", ln)
            nums = [el.val for el in init.elems]
            bits = max(fit_bits(v) for v in nums)
            items = ", ".join(str(v & mask(bits)) for v in nums)
            blob = b"".join(struct.pack(FMT[bits], v & mask(bits)) for v in nums)
            self.ditems.append((sym, blob, f"{sym}: {DWM[bits]} {items}"))
            self.globals[k] = {"kind": "arr", "bits": bits, "sym": sym,
                               "len": len(nums), "access": acc, "mod": mod, "global": True}
            return
        if init is None:
            raise CErr("genel kapsam değişkeni başlangıç değeri ister", ln)
        val = self.const_int(init, ln)
        bits = fit_bits(val)
        v = val & mask(bits)
        self.ditems.append((sym, struct.pack(FMT[bits], v), f"{sym}: {DWM[bits]} {v}"))
        self.globals[k] = {"kind": "b", "bits": bits, "sym": sym,
                           "access": acc, "mod": mod, "global": True}

    def gen_func(self, fd):
        self.scopes = [{}]; self.frame = 0
        self.curfunc = fd.name; self.curmod = fd.mod; self.loops = []
        f = self.funcs[f"{fd.mod}.{fd.name}"]
        param_slots = []
        for pn, pty in f.params:
            if pn in self.scopes[0]:
                raise CErr(f"'{pn}' parametresi birden fazla kez tanımlanmış", fd.line)
            off = self.alloc(8)
            if pty[0] == "b":
                self.scopes[0][pn] = {"kind": "b", "bits": pty[1], "off": off}
                param_slots.append((off, pty[1]))
            else:
                ptr = self.ptr_from_ty(pty, fd.line)
                self.scopes[0][pn] = {"kind": "p", "ptr": ptr, "off": off}
                param_slots.append((off, 64))
        outer = self.items
        self.items = []
        for st in fd.body:
            self.gen_stmt(st)
        self.X("xor32", RAX, RAX)
        self.X("leave"); self.X("ret")
        body = self.items
        self.items = outer

        uses_rbx = any(
            isinstance(op, tuple)
            and op[0] not in ("fsym", "lbl", "cmt")
            and RBX in op[1:]
            for op in body
        )
        rbx_off = self.alloc(8) if uses_rbx else 0

        self.fsym(zsym(fd.mod, fd.name))
        self.cmt(f"fonk {fd.mod}.{fd.name} — {self.src}:{fd.line}")
        self.X("push_r", RBP)
        self.X("movrr", RBP, RSP)
        frame = (max(self.frame, 8) + 15) // 16 * 16
        if frame: self.X("alu_i", "sub", RSP, frame)
        if uses_rbx:
            self.X("str", 8, RBP, -rbx_off, RBX)
        for i, (off, pb) in enumerate(param_slots):
            if i < 6:
                self.X("str", 8, RBP, -off, regno(ARGREGS[i]))
            else:
                caller_off = 16 + (i - 6) * 8
                self.X("ldr", 8, RAX, RBP, caller_off)
                self.X("str", 8, RBP, -off, RAX)

        if uses_rbx:
            for op in body:
                if isinstance(op, tuple) and op[0] == "leave":
                    self.X("ldr", 8, RBX, RBP, -rbx_off)
                self.items.append(op)
        else:
            self.items.extend(body)

    def gen_stmt(self, s):
        self.cmt(f"{self.src}:{getattr(s, 'line', '?')}")
        if isinstance(s, Decl): self.gen_decl(s)
        elif isinstance(s, Assign): self.gen_assign(s)
        elif isinstance(s, If): self.gen_if(s)
        elif isinstance(s, Loop): self.gen_loop(s)
        elif isinstance(s, Break):
            if not self.loops:
                raise CErr("'kir' yalnızca 'dongu' içinde kullanılabilir", s.line)
            self.X("jmp_l", self.loops[-1][1])
        elif isinstance(s, Continue):
            if not self.loops:
                raise CErr("'devam' yalnızca 'dongu' içinde kullanılabilir", s.line)
            self.X("jmp_l", self.loops[-1][0])
        elif isinstance(s, Ret): self.gen_ret(s)
        elif isinstance(s, Birak):
            self.gen_expr(s.value)
            self.X("movrr", RDI, RAX)
            self.X("call_f", "__zera_free")
            self.uses_heap = True
        elif isinstance(s, Unsafe):
            for st in s.body: self.gen_stmt(st)
        elif isinstance(s, ExprStmt): self.gen_expr(s.e)
        else: raise CErr(f"bilinmeyen deyim: {s!r}", getattr(s, "line", 0))

    def gen_if(self, s):
        self.gen_expr(s.cond)
        c, e2 = self.newlbl(), self.newlbl()
        Lc, Le = f".L{c}c", f".L{e2}e"
        self.X("test_r", RAX)
        self.X("jcc_l", "z", Lc)
        self.push_scope()
        for st in s.then: self.gen_stmt(st)
        self.pop_scope()
        if s.els is not None:
            self.X("jmp_l", Le)
            self.lbl(Lc)
            self.push_scope()
            for st in s.els: self.gen_stmt(st)
            self.pop_scope()
            self.lbl(Le)
        else:
            self.lbl(Lc)

    def gen_loop(self, s):
        a, b = self.newlbl(), self.newlbl()
        Ls, Le = f".L{a}s", f".L{b}e"
        self.lbl(Ls)
        self.loops.append((Ls, Le))
        self.push_scope()
        for st in s.body: self.gen_stmt(st)
        self.pop_scope()
        self.loops.pop()
        self.X("jmp_l", Ls)
        self.lbl(Le)

    def gen_ret(self, s):
        self.gen_expr(s.value)
        f = self.funcs[f"{self.curmod}.{self.curfunc}"]
        r = self.ret_bits(f.retty)
        if r < 64:
            self.X("alu_i32", "and", RAX, mask(r))
        self.X("leave"); self.X("ret")

    def gen_decl(self, s):
        cur_scope = self.scopes[-1]
        if s.name in cur_scope:
            raise CErr(f"'{s.name}' bu kapsamda zaten tanımlı", s.line)
        if s.ty is not None:
            if s.ty[0] == "s":
                st = self.resolve_struct(s.ty[1], s.line)
                off = self.alloc(st.size)
                cur_scope[s.name] = {"kind": "struct", "st": st, "off": off}
                for k in range(0, st.size, 8):
                    self.X("str_i", 8, RBP, k - off, 0)
                return
            if s.ty[0] in ("pb", "ps", "pf"):
                ptr = self.ptr_from_ty(s.ty, s.line)
                off = self.alloc(8)
                cur_scope[s.name] = {"kind": "p", "ptr": ptr, "off": off}
                if s.init is None:
                    self.X("str_i", 8, RBP, -off, 0)
                elif isinstance(s.init, Str) and ptr == ("b", 8):
                    sym, _ = self.add_str(s.init.data)
                    self.X("lea_rel", RAX, sym)
                    self.X("str", 8, RBP, -off, RAX)
                elif isinstance(s.init, (Str, ArrayLit)):
                    raise CErr("pointer'a bu başlangıç değeri verilemez", s.line)
                else:
                    self.gen_expr(s.init)
                    self.X("str", 8, RBP, -off, RAX)
                return
            if isinstance(s.init, Str):
                raise CErr('string için tip bildirilemez', s.line)
            if isinstance(s.init, ArrayLit):
                raise CErr("dizi için tip bildirimi yok (a = [...] kullan)", s.line)
            off = self.alloc(8)
            cur_scope[s.name] = {"kind": "b", "bits": s.ty[1], "off": off}
            if s.init is None:
                self.X("str_i", 8, RBP, -off, 0)
            else:
                self.gen_expr(s.init)
                self.X("str", s.ty[1] // 8, RBP, -off, RAX)
            return
        if isinstance(s.init, Str):
            self.make_local_str(s.name, s.init); return
        if isinstance(s.init, ArrayLit):
            self.make_local_arr(s.name, s.init); return
        bits, ptr, _ = self.gen_expr(s.init)
        off = self.alloc(8)
        if ptr is None:
            cur_scope[s.name] = {"kind": "b", "bits": bits, "off": off}
            self.X("str", bits // 8, RBP, -off, RAX)
        else:
            cur_scope[s.name] = {"kind": "p", "ptr": ptr, "off": off}
            self.X("str", 8, RBP, -off, RAX)

    def make_local_str(self, name, v):
        sym, lnth = self.add_str(v.data)
        offp = self.alloc(8); offl = self.alloc(8)
        self.scopes[-1][name] = {"kind": "str", "off": offp, "off2": offl}
        self.X("lea_rel", RAX, sym)
        self.X("str", 8, RBP, -offp, RAX)
        self.X("mov_i", RAX, lnth)
        self.X("str", 8, RBP, -offl, RAX)

    def make_local_arr(self, name, v):
        bits = self.arr_bits(v)
        stride = bits // 8
        n = len(v.elems)
        off = self.alloc(n * stride)
        self.scopes[-1][name] = {"kind": "arr", "bits": bits, "off": off, "len": n}
        for i, el in enumerate(v.elems):
            self.gen_expr(el)
            self.X("str", bits // 8, RBP, i * stride - off, RAX)

    def arr_bits(self, v):
        if not v.elems:
            raise CErr("boş dizi literali genişliği belirlenemedi", v.line)
        if all(isinstance(el, (Num, Chr)) for el in v.elems):
            return max(fit_bits(el.val) for el in v.elems)
        return max(self.static_type(el)[0] for el in v.elems)

    def static_type(self, e):
        if isinstance(e, Num): return fit_bits(e.val), None
        if isinstance(e, Chr): return 8, None
        if isinstance(e, Bos): return 64, None
        if isinstance(e, Cast):
            k = e.ty[0]
            if k == "b": return e.ty[1], None
            if k == "pb": return 64, ("b", e.ty[1])
            if k == "ps": return 64, ("s", e.ty[1])
            return 64, ("f", e.ty[1])
        if isinstance(e, SignCast):
            return self.static_type(e.e)
        if isinstance(e, Un):
            if e.op == "degil": return 8, None
            if e.op == "-" and isinstance(e.e, Num): return fit_bits(-e.e.val), None
            return self.static_type(e.e)
        if isinstance(e, Bin):
            if e.op in ("ve", "veya", "==", "!=", "<", ">", "<=", ">="): return 8, None
            bl, pl = self.static_type(e.l)
            br, pr = self.static_type(e.r)
            if e.op == "-" and pl and pr: return 64, None
            if e.op in ("+", "-") and (pl or pr):
                raise CErr("pointer üzerinde '+'/'-' yok; be(p, n), bc(p, n), adres(p[n]) veya p - q kullanın", e.line)
            return max(bl, br), None
        if isinstance(e, Var):
            c = self.r_const(e.name)
            if c: return c["bits"], None
            info = self.lookup_local(e.name)
            if info is None:
                info = self.r_global(e.name, e.line)
            if info is not None:
                if info["kind"] == "b": return info["bits"], None
                if info["kind"] == "str": return 64, ("b", 8)
                if info["kind"] == "p": return 64, info["ptr"]
            raise CErr(f"tanımsız değişken: '{e.name}'", e.line)
        if isinstance(e, Member):
            if isinstance(e.base, Var):
                info = self.lookup_local(e.base.name)
                if info is not None and info["kind"] == "str" and e.name == "uzunluk":
                    return 64, None
                if info is None:
                    g_self = self.r_global(e.base.name, e.line)
                    if g_self is not None and g_self["kind"] == "str" and e.name == "uzunluk":
                        return 64, None
            if isinstance(e.base, Member) and isinstance(e.base.base, Var) and e.name == "uzunluk":
                g = self.globals.get(f"{e.base.base.name}.{e.base.name}")
                if g is not None and g["kind"] == "str":
                    return 64, None
            st = self.resolve_member_struct(e.base, e.line)
            if st is not None and e.name in st.fields:
                _, (_, fbits, fptr) = st.fields[e.name]
                return fbits, fptr
        if isinstance(e, New):
            return 64, ("b", e.ty[1]) if e.ty[0] == "b" else ("s", e.ty[1])
        if isinstance(e, Call) and isinstance(e.callee, Var) and e.callee.name in ("be", "bc") and len(e.args) == 2:
            return 64, self.static_type(e.args[0])[1]
        if isinstance(e, PtrLoad): return e.bits, None
        raise CErr("statik tip çıkarılamadı", getattr(e, "line", 0))

    def resolve_member_struct(self, base, line):
        if isinstance(base, Var):
            info = self.lookup_local(base.name)
            if info is not None:
                if info["kind"] == "struct": return info["st"]
                if info["kind"] == "p" and info["ptr"][0] == "s":
                    return self.resolve_struct(info["ptr"][1], line)
            g = self.r_global(base.name, line)
            if g is not None and g["kind"] == "p" and g["ptr"][0] == "s":
                return self.resolve_struct(g["ptr"][1], line)
            return None
        if isinstance(base, Member):
            st = self.resolve_member_struct(base.base, line)
            if st is not None and base.name in st.fields:
                _, (_, _, fptr) = st.fields[base.name]
                if fptr is not None and fptr[0] == "s":
                    return self.resolve_struct(fptr[1], line)
        return None

    def gen_assign(self, s):
        t, v = s.target, s.value
        if isinstance(t, Var):
            name = t.name
            if self.r_const(name) is not None:
                raise CErr(f"sabite atama yapılamaz: '{name}'", s.line)
            info = self.lookup_local(name)
            ginfo = self.r_global(name, s.line) if info is None else None
            if isinstance(v, Str):
                if info and info["kind"] == "str":
                    sym, lnth = self.add_str(v.data)
                    self.X("lea_rel", RAX, sym)
                    self.X("str", 8, RBP, -info["off"], RAX)
                    self.X("mov_i", RAX, lnth)
                    self.X("str", 8, RBP, -info["off2"], RAX); return
                if info and info["kind"] == "p" and info["ptr"] == ("b", 8):
                    sym, _ = self.add_str(v.data)
                    self.X("lea_rel", RAX, sym)
                    self.X("str", 8, RBP, -info["off"], RAX); return
                if ginfo and ginfo["kind"] == "str":
                    sym, lnth = self.add_str(v.data)
                    self.X("lea_rel", RAX, sym)
                    self.X("stg", 8, RAX, ginfo["sym"])
                    self.X("mov_i", RAX, lnth)
                    self.X("stg", 8, RAX, ginfo["sym2"]); return
                if info or ginfo:
                    raise CErr(f"'{name}' string değil; string atanamaz", s.line)
                self.make_local_str(name, v); return
            if isinstance(v, ArrayLit):
                if info or ginfo:
                    raise CErr("diziye yeniden liste atanamaz", s.line)
                self.make_local_arr(name, v); return
            bits, ptr, _ = self.gen_expr(v)
            if info:
                if info["kind"] == "b":
                    self.X("str", info["bits"] // 8, RBP, -info["off"], RAX); return
                if info["kind"] == "p":
                    self.X("str", 8, RBP, -info["off"], RAX); return
                raise CErr(f"'{name}' doğrudan değer atanamaz", s.line)
            if ginfo:
                if ginfo["kind"] == "str":
                    self.X("stg", 8, RAX, ginfo["sym"]); return
                if ginfo["kind"] in ("b", "p"):
                    self.X("stg", ginfo["bits"] // 8, RAX, ginfo["sym"]); return
                raise CErr(f"'{name}' doğrudan değer atanamaz", s.line)
            off = self.alloc(8)
            if ptr is None:
                self.scopes[-1][name] = {"kind": "b", "bits": bits, "off": off}
                self.X("str", bits // 8, RBP, -off, RAX)
            else:
                self.scopes[-1][name] = {"kind": "p", "ptr": ptr, "off": off}
                self.X("str", 8, RBP, -off, RAX)
            return
        if isinstance(t, Index):
            tb, tp = self.gen_addr(t)
            if tb == 0: raise CErr("yapı değerine doğrudan atama yapılamaz", s.line)
            self.X("push_r", RAX)
            self.gen_expr(v)
            self.X("pop_r", RBX)
            self.X("str", tb // 8, RBX, 0, RAX); return
        if isinstance(t, Member):
            if isinstance(t.base, Var):
                info = self.lookup_local(t.base.name)
                if info is not None and info["kind"] == "str" and t.name == "uzunluk":
                    raise CErr("string uzunluğu salt okunurdur", s.line)
                if info is None:
                    g_self = self.r_global(t.base.name, s.line)
                    if g_self is not None and g_self["kind"] == "str" and t.name == "uzunluk":
                        raise CErr("string uzunluğu salt okunurdur", s.line)
                    g = self.globals.get(f"{t.base.name}.{t.name}")
                    if g is not None:
                        if g["access"] != "umumi" and g["mod"] != self.curmod:
                            raise CErr(f"'{t.base.name}.{t.name}' mahrem; dışarıdan erişilemez", s.line)
                        if g["kind"] not in ("b", "p"):
                            raise CErr(f"'{t.base.name}.{t.name}' doğrudan atanamaz", s.line)
                        self.gen_expr(v)
                        self.X("stg", g["bits"] // 8, RAX, g["sym"]); return
                    if self.consts.get(f"{t.base.name}.{t.name}") is not None:
                        raise CErr("sabite atama yapılamaz", s.line)
            if isinstance(t.base, Member) and isinstance(t.base.base, Var) and t.name == "uzunluk":
                g = self.globals.get(f"{t.base.base.name}.{t.base.name}")
                if g is not None and g["kind"] == "str":
                    raise CErr("string uzunluğu salt okunurdur", s.line)
            bits, ptr = self.gen_addr(t)
            if bits == 0: raise CErr("yapı değerine doğrudan atama yapılamaz", s.line)
            self.X("push_r", RAX)
            self.gen_expr(v)
            self.X("pop_r", RBX)
            self.X("str", bits // 8, RBX, 0, RAX); return
        if isinstance(t, PtrLoad):
            self.gen_expr(t.base)
            self.X("push_r", RAX)
            self.gen_expr(v)
            self.X("pop_r", RBX)
            self.X("str", t.bits // 8, RBX, 0, RAX); return
        raise CErr("geçersiz atama hedefi", s.line)

    def gen_addr(self, e):
        if isinstance(e, Index):
            base = e.base
            if isinstance(base, Var):
                info = self.lookup_local(base.name)
                if info is None:
                    info = self.r_global(base.name, e.line)
                if info is not None and info["kind"] == "arr":
                    if info.get("global"):
                        self.X("lea_rel", RAX, info["sym"])
                    else:
                        self.X("lea_b", RAX, RBP, -info["off"])
                    self.X("push_r", RAX)
                    self.gen_expr(e.idx)
                    self.X("imul_i", RAX, info["bits"] // 8)
                    self.X("pop_r", RBX)
                    self.X("alu_rr", "add", RAX, RBX)
                    return info["bits"], None
                if info is not None and info["kind"] == "str":
                    if info.get("global"):
                        self.X("ldg", 8, RAX, info["sym"])
                    else:
                        self.X("ldr", 8, RAX, RBP, -info["off"])
                    self.X("push_r", RAX)
                    self.gen_expr(e.idx)
                    self.X("pop_r", RBX)
                    self.X("alu_rr", "add", RAX, RBX)
                    return 8, None
                if info is not None and info["kind"] == "struct":
                    raise CErr("yapı üzerinde indeksleme olmaz", e.line)
                if info is not None and info["kind"] == "b":
                    raise CErr(f"'{base.name}' bir dizi değil; *bN ya da .bN kullanın", e.line)
            bits, ptr, _ = self.gen_expr(base)
            if ptr is None:
                raise CErr("ham b64 üzerinde indeksleme yok; önce *bN cast", e.line)
            if ptr[0] == "f":
                raise CErr("fonksiyon pointer'ı üzerinde indeksleme olmaz", e.line)
            if ptr[0] == "b":
                self.X("push_r", RAX)
                self.gen_expr(e.idx)
                self.X("imul_i", RAX, ptr[1] // 8)
                self.X("pop_r", RBX)
                self.X("alu_rr", "add", RAX, RBX)
                return ptr[1], None
            st = self.resolve_struct(ptr[1], e.line)
            self.X("push_r", RAX)
            self.gen_expr(e.idx)
            self.X("imul_i", RAX, st.size)
            self.X("pop_r", RBX)
            self.X("alu_rr", "add", RAX, RBX)
            return 0, ("s", ptr[1])
        if isinstance(e, Member):
            st = self.struct_base_addr(e.base, e.line)
            if e.name not in st.fields:
                raise CErr(f"'{st.name}' içinde '{e.name}' alanı yok", e.line)
            foff, (fkind, fbits, fptr) = st.fields[e.name]
            if fkind == "p" and fptr[0] == "s":
                self.resolve_struct(fptr[1], e.line)
            self.X("lea_b", RAX, RAX, foff)
            return fbits, fptr
        raise CErr("geçersiz adres ifadesi", getattr(e, "line", 0))

    def struct_base_addr(self, base, line):
        if isinstance(base, Var):
            info = self.lookup_local(base.name)
            if info is not None and info["kind"] == "struct":
                self.X("lea_b", RAX, RBP, -info["off"])
                return info["st"]
            if info is not None and info["kind"] == "p" and info["ptr"][0] == "s":
                self.X("ldr", 8, RAX, RBP, -info["off"])
                return self.resolve_struct(info["ptr"][1], line)
            g = self.r_global(base.name, line) if info is None else None
            if g is not None and g["kind"] == "p" and g["ptr"][0] == "s":
                self.X("ldg", 8, RAX, g["sym"])
                return self.resolve_struct(g["ptr"][1], line)
            raise CErr(f"'{base.name}' bir yapı ya da *yapı değil", line)
        if isinstance(base, Index):
            tb, tp = self.gen_addr(base)
            if tp is None or tp[0] != "s":
                raise CErr("indekslenen ifade yapı değil", line)
            return self.resolve_struct(tp[1], line)
        if isinstance(base, Member):
            tb, tp = self.gen_addr(base)
            if tp is None or tp[0] != "s":
                raise CErr(f"'{base.name}' alanı bir *yapı değil", line)
            self.X("ldr", 8, RAX, RAX, 0)
            return self.resolve_struct(tp[1], line)
        bits, ptr, _ = self.gen_expr(base)
        if ptr is None or ptr[0] != "s":
            raise CErr("ifade bir *yapı göstermiyor", line)
        return self.resolve_struct(ptr[1], line)

    def gen_expr(self, e):
        """(bits, ptr, sign) üçlüsü döner; sign: None | 's' | 'u' | 'lit' | 'slit'"""
        if isinstance(e, Num):
            bits = fit_bits(e.val)
            self.X("mov_i", RAX, e.val & mask(bits))
            return bits, None, "lit"
        if isinstance(e, Chr):
            self.X("mov_i", RAX, e.val)
            return 8, None, "lit"
        if isinstance(e, Bos):
            self.X("xor32", RAX, RAX)
            return 64, None, "lit"
        if isinstance(e, Str):
            raise CErr("string yalnızca değişkene atanabilir", e.line)
        if isinstance(e, ArrayLit):
            raise CErr("dizi literali yalnızca atamada kullanılabilir", e.line)
        if isinstance(e, TipLit):
            raise CErr("tür ifadesi yalnızca boyut()/hiza() içinde kullanılır", e.line)
        if isinstance(e, Var):
            return self.gen_var(e)
        if isinstance(e, Un):
            if e.op == "degil":
                self.gen_expr(e.e)
                self.X("test_r", RAX)
                self.X("setcc", "z")
                self.X("movzx_eax_al")
                return 8, None, None
            if e.op == "~":
                bits, ptr, sign = self.gen_expr(e.e)
                self.X("not_r", RAX)
                if bits < 64:
                    self.X("alu_i32", "and", RAX, mask(bits))
                return bits, ptr, None
            if e.op == "-" and isinstance(e.e, Num):
                val = -e.e.val
                bits = fit_bits(val)
                self.X("mov_i", RAX, val & mask(64))
                return bits, None, "slit"
            bits, ptr, sign = self.gen_expr(e.e)
            self.X("neg_r", RAX)
            if bits < 64:
                self.X("alu_i32", "and", RAX, mask(bits))
            return bits, ptr, None
        if isinstance(e, Cast):
            _, _, inner_sign = self.gen_expr(e.e)
            k = e.ty[0]
            if k == "b":
                b = e.ty[1]
                if b < 64 and inner_sign != "s":
                    self.X("alu_i32", "and", RAX, mask(b))
                return b, None, None
            if k == "pb": return 64, ("b", e.ty[1]), None
            if k == "ps": return 64, ("s", e.ty[1]), None
            return 64, ("f", e.ty[1]), None
        if isinstance(e, SignCast):
            bits, ptr, _ = self.gen_expr(e.e)
            if e.sign == "s":
                if bits == 8:    self.X("movsx8")
                elif bits == 16: self.X("movsx16")
                elif bits == 32: self.X("movsx32")
            else:
                if bits == 8:    self.X("movzx_eax_al")
                elif bits == 16: self.X("movzx16_r")
                elif bits == 32: self.X("mov32_rr", RAX, RAX)
            return bits, ptr, e.sign
        if isinstance(e, New):
            if e.ty[0] == "b":
                unit, ptr = e.ty[1] // 8, ("b", e.ty[1])
            else:
                st = self.resolve_struct(e.ty[1], e.line)
                unit, ptr = st.size, ("s", e.ty[1])
            if e.count is None:
                self.X("mov_i", RDI, unit)
            else:
                self.gen_expr(e.count)
                self.X("imul_i", RAX, unit)
                self.X("movrr", RDI, RAX)
            self.X("call_f", "__zera_alloc")
            self.uses_heap = True
            return 64, ptr, None
        if isinstance(e, Bin):
            return self.gen_bin(e)
        if isinstance(e, Call):
            return self.gen_call(e)
        if isinstance(e, Index):
            tb, tp = self.gen_addr(e)
            if tb == 0:
                raise CErr("yapı değeri doğrudan kullanılamaz: p[i].alan yazın", e.line)
            self.X("ldmm", tb // 8)
            return tb, tp, None
        if isinstance(e, Member):
            return self.gen_member(e)
        if isinstance(e, PtrLoad):
            self.gen_expr(e.base)
            self.X("ldmm", e.bits // 8)
            return e.bits, None, None
        raise CErr("bilinmeyen ifade", getattr(e, "line", 0))

    def gen_var(self, e):
        name = e.name
        c = self.r_const(name)
        if c is not None:
            if c["scopes"] is not None and self.curfunc not in c["scopes"]:
                raise CErr(f"'{name}' sabitinin kapsamı dışında kullanılıyor", e.line)
            v = c["val"]
            self.X("mov_i", RAX, v & mask(64))
            return c["bits"], None, ("slit" if v < 0 else "lit")
        info = self.lookup_local(name)
        if info is not None:
            if info["kind"] == "b":
                self.op_ld_local(info["off"], info["bits"])
                return info["bits"], None, None
            if info["kind"] == "p":
                self.X("ldr", 8, RAX, RBP, -info["off"])
                return 64, info["ptr"], None
            if info["kind"] == "str":
                self.X("ldr", 8, RAX, RBP, -info["off"])
                return 64, ("b", 8), None
            raise CErr(f"'{name}' dizisinin/yapısının kendisi değer değil", e.line)
        g = self.r_global(name, e.line)
        if g is not None:
            if g["kind"] == "b":
                self.op_ld_global(g["sym"], g["bits"])
                return g["bits"], None, None
            if g["kind"] == "p":
                self.X("ldg", 8, RAX, g["sym"])
                return 64, g["ptr"], None
            if g["kind"] == "str":
                self.X("ldg", 8, RAX, g["sym"])
                return 64, ("b", 8), None
            raise CErr(f"'{name}' dizisinin kendisi değer değil", e.line)
        raise CErr(f"tanımsız değişken: '{name}'", e.line)

    def gen_member(self, e):
        base = e.base
        if isinstance(base, Var):
            info = self.lookup_local(base.name)
            if info is not None and info["kind"] == "str":
                if e.name == "uzunluk":
                    self.X("ldr", 8, RAX, RBP, -info["off2"])
                    return 64, None, None
                raise CErr(f"string üzerinde yalnızca '.uzunluk' erişimi vardır ('{e.name}' geçersiz)", e.line)
            if info is not None and info["kind"] in ("struct", "p"):
                bits, ptr = self.gen_addr(e)
                self.X("ldmm", bits // 8)
                return bits, ptr, None
            if info is not None:
                raise CErr(f"'{base.name}' üzerinde alan erişimi olmaz", e.line)
            g_self = self.r_global(base.name, e.line)
            if g_self is not None and g_self["kind"] == "str":
                if e.name == "uzunluk":
                    self.X("ldg", 8, RAX, g_self["sym2"])
                    return 64, None, None
                raise CErr(f"string üzerinde yalnızca '.uzunluk' erişimi vardır ('{e.name}' geçersiz)", e.line)
            if g_self is not None and g_self["kind"] == "p" and g_self["ptr"][0] == "s":
                bits, ptr = self.gen_addr(e)
                self.X("ldmm", bits // 8)
                return bits, ptr, None
            k = f"{base.name}.{e.name}"
            g = self.globals.get(k)
            if g is not None:
                if g["access"] != "umumi" and g["mod"] != self.curmod:
                    raise CErr(f"'{k}' mahrem; dışarıdan erişilemez", e.line)
                if g["kind"] == "b":
                    self.op_ld_global(g["sym"], g["bits"])
                    return g["bits"], None, None
                if g["kind"] == "p":
                    self.X("ldg", 8, RAX, g["sym"])
                    return 64, g["ptr"], None
                if g["kind"] == "str":
                    self.X("ldg", 8, RAX, g["sym"])
                    return 64, ("b", 8), None
                raise CErr(f"'{k}' dizisinin kendisi değer değil", e.line)
            c = self.consts.get(k)
            if c is not None:
                if c["scopes"] is not None and self.curfunc not in c["scopes"]:
                    raise CErr(f"'{k}' sabitinin kapsamı dışında kullanılıyor", e.line)
                v = c["val"]
                self.X("mov_i", RAX, v & mask(64))
                return c["bits"], None, ("slit" if v < 0 else "lit")
            raise CErr(f"'{k}' bulunamadı (modül, kume ya da alan değil)", e.line)
        if isinstance(base, Member) and isinstance(base.base, Var) and e.name == "uzunluk":
            k = f"{base.base.name}.{base.name}"
            g = self.globals.get(k)
            if g is not None and g["kind"] == "str":
                if g["access"] != "umumi" and g["mod"] != self.curmod:
                    raise CErr(f"'{k}' mahrem; dışarıdan erişilemez", e.line)
                self.X("ldg", 8, RAX, g["sym2"])
                return 64, None, None
        bits, ptr = self.gen_addr(e)
        self.X("ldmm", bits // 8)
        return bits, ptr, None

    def resolve_explicit_sign(self, sl, sr, op, line):
        if sl == "s" and sr in ("s", "lit", "slit"):
            return True
        if sr == "s" and sl in ("s", "lit", "slit"):
            return True
        if sl == "u" and sr == "slit":
            raise CErr(f"negatif literal işaretsiz '{op}' işleminde doğrudan kullanılamaz; u(...) kullanın", line)
        if sr == "u" and sl == "slit":
            raise CErr(f"negatif literal işaretsiz '{op}' işleminde doğrudan kullanılamaz; u(...) kullanın", line)
        if sl == "u" and sr in ("u", "lit"):
            return False
        if sr == "u" and sl in ("u", "lit"):
            return False
        if {sl, sr} == {"s", "u"}:
            raise CErr(f"işaret uyuşmazlığı: '{op}' işleminde i(...) ve u(...) birlikte kullanılamaz", line)
        raise CErr(f"işaret belirtilmedi: '{op}' işlemi için i(...) veya u(...) kullanın", line)

    def gen_bin(self, e):
        op = e.op
        if op == "ve":
            Lf, Le = self.newlbl(), self.newlbl()
            self.gen_expr(e.l)
            self.X("test_r", RAX); self.X("jcc_l", "z", f".L{Lf}")
            self.gen_expr(e.r)
            self.X("test_r", RAX); self.X("jcc_l", "z", f".L{Lf}")
            self.X("mov_eax_i", 1); self.X("jmp_l", f".L{Le}")
            self.lbl(f".L{Lf}"); self.X("xor32", RAX, RAX)
            self.lbl(f".L{Le}")
            return 8, None, None
        if op == "veya":
            Lt, Le = self.newlbl(), self.newlbl()
            self.gen_expr(e.l)
            self.X("test_r", RAX); self.X("jcc_l", "nz", f".L{Lt}")
            self.gen_expr(e.r)
            self.X("test_r", RAX); self.X("jcc_l", "nz", f".L{Lt}")
            self.X("xor32", RAX, RAX); self.X("jmp_l", f".L{Le}")
            self.lbl(f".L{Lt}"); self.X("mov_eax_i", 1)
            self.lbl(f".L{Le}")
            return 8, None, None
        if op in ("==", "!="):
            _, _, sl = self.gen_expr(e.l); self.X("push_r", RAX)
            _, _, sr = self.gen_expr(e.r); self.X("movrr", RBX, RAX)
            self.X("pop_r", RAX)
            if (sl == "s" and sr not in ("s", "lit", "slit")) or (sr == "s" and sl not in ("s", "lit", "slit")):
                raise CErr(f"işaret uyuşmazlığı: '{op}' işleminde iki taraf da aynı işaret görünümünde olmalı", e.line)
            self.X("alu_rr", "cmp", RAX, RBX)
            cc = "z" if op == "==" else "nz"
            self.X("setcc", cc); self.X("movzx_eax_al")
            return 8, None, None
        if op in ("<", ">", "<=", ">="):
            _, _, sl = self.gen_expr(e.l); self.X("push_r", RAX)
            _, _, sr = self.gen_expr(e.r); self.X("movrr", RBX, RAX)
            self.X("pop_r", RAX)
            signed = self.resolve_explicit_sign(sl, sr, op, e.line)
            self.X("alu_rr", "cmp", RAX, RBX)
            if signed:
                cc = {"<": "l", ">": "g", "<=": "le", ">=": "ge"}[op]
            else:
                cc = {"<": "b", ">": "a", "<=": "be", ">=": "ae"}[op]
            self.X("setcc", cc); self.X("movzx_eax_al")
            return 8, None, None
        bl, pl, sl = self.gen_expr(e.l); self.X("push_r", RAX)
        br, pr, sr = self.gen_expr(e.r); self.X("movrr", RBX, RAX)
        self.X("pop_r", RAX)
        bits = max(bl, br)
        ptr = None
        out_sign = None
        if op in ("+", "-") and (pl or pr):
            if op == "-" and pl and pr:
                bits = 64
                ptr = None
            else:
                raise CErr("pointer üzerinde '+'/'-' kullanılmaz; be(p, n), bc(p, n), adres(p[n]) veya p - q kullanın", e.line)
        if op == "+": self.X("alu_rr", "add", RAX, RBX)
        elif op == "-": self.X("alu_rr", "sub", RAX, RBX)
        elif op == "*": self.X("imul_rr", RAX, RBX)
        elif op in ("/", ";"):
            signed = self.resolve_explicit_sign(sl, sr, op, e.line)
            if self.mode == "k":
                self.emit_div0_check(e.line)
            if signed:
                self.X("cqo")
                self.X("idiv_r", RBX)
            else:
                self.X("xor32", RDX, RDX)
                self.X("div_r", RBX)
            if op == ";":
                self.X("movrr", RAX, RDX)
            out_sign = "s" if signed else "u"
        elif op == "//":
            bits = bl
            self.X("movrr", RCX, RBX)
            self.X("shl_cl", RAX)
            out_sign = sl if sl in ("s", "u") else None
        elif op == "\\\\":
            bits = bl
            if sl not in ("s", "u"):
                raise CErr("işaret belirtilmedi: sağa kaydırma (\\\\) için sol terimde i(...) veya u(...) kullanın", e.line)
            self.X("movrr", RCX, RBX)
            if sl == "s":
                self.X("sar_cl", RAX)
            else:
                self.X("shr_cl", RAX)
            out_sign = sl
        elif op == "@": self.X("alu_rr", "and", RAX, RBX)
        elif op == "\\": self.X("alu_rr", "or", RAX, RBX)
        elif op == "#": self.X("alu_rr", "xor", RAX, RBX)
        else: raise CErr(f"bilinmeyen işleç: '{op}'", e.line)
        if bits < 64:
            self.X("alu_i32", "and", RAX, mask(bits))
        return bits, ptr, out_sign

    def emit_call_sequence(self, args, direct_sym=None, callee_expr=None, line=0):
        n = len(args)
        is_indirect = (direct_sym is None)
        if is_indirect:
            _, ptr, _ = self.gen_expr(callee_expr)
            if ptr is None or ptr[0] != "f":
                raise CErr("çağrılan ifade fonksiyon veya fonksiyon pointer'ı değil", line)
            retty, param_tys = ptr[1]
            if n != len(param_tys):
                raise CErr(f"fonksiyon pointer'ı {len(param_tys)} parametre alıyor, {n} verildi", line)
            self.X("push_r", RAX)
        else:
            retty = None

        for a in args:
            self.gen_expr(a)
            self.X("push_r", RAX)

        stack_args = max(0, n - 6)
        if stack_args == 0:
            for i in reversed(range(n)):
                self.X("pop_r", regno(ARGREGS[i]))
            if is_indirect:
                self.X("pop_r", R11)
                self.X("call_r", R11)
            else:
                self.X("call_f", direct_sym)
            return retty

        for i in range(6):
            self.X("ldr", 8, regno(ARGREGS[i]), RSP, (stack_args + 5 - i) * 8)
        if is_indirect:
            self.X("ldr", 8, R11, RSP, (stack_args + 6) * 8)

        pushed_bytes = (n + (1 if is_indirect else 0)) * 8
        pad_slots = 1 if (stack_args % 2 == 1) else 0
        call_stack_bytes = (stack_args + pad_slots) * 8
        diff = pushed_bytes - call_stack_bytes

        for j in reversed(range(stack_args)):
            src_off = (stack_args - 1 - j) * 8
            dst_off = diff + j * 8
            if src_off != dst_off:
                self.X("ldr", 8, RAX, RSP, src_off)
                self.X("str", 8, RSP, dst_off, RAX)

        if diff > 0:
            self.X("alu_i", "add", RSP, diff)
        if is_indirect:
            self.X("call_r", R11)
        else:
            self.X("call_f", direct_sym)
        self.X("alu_i", "add", RSP, call_stack_bytes)
        return retty

    def gen_call(self, e):
        callee = e.callee
        if isinstance(callee, Var):
            name = callee.name
            if self.lookup_local(name) is None and self.r_global(name, e.line) is None:
                f, k = self.r_func(name, e.line)
                if f is None:
                    return self.gen_intrinsic(name, e, k)
                if len(e.args) != len(f.params):
                    raise CErr(f"'{k}' {len(f.params)} parametre alıyor, {len(e.args)} verildi", e.line)
                self.emit_call_sequence(e.args, direct_sym=zsym(f.mod, f.name), line=e.line)
                return self.ret_bits(f.retty), self.ret_ptr(f.retty), None
        elif isinstance(callee, Member) and isinstance(callee.base, Var):
            bname = callee.base.name
            if self.lookup_local(bname) is None and self.r_global(bname, e.line) is None:
                qname = f"{bname}.{callee.name}"
                if qname not in self.globals:
                    f, k = self.r_func(qname, e.line)
                    if f is None:
                        return self.gen_intrinsic(qname, e, k)
                    if len(e.args) != len(f.params):
                        raise CErr(f"'{k}' {len(f.params)} parametre alıyor, {len(e.args)} verildi", e.line)
                    self.emit_call_sequence(e.args, direct_sym=zsym(f.mod, f.name), line=e.line)
                    return self.ret_bits(f.retty), self.ret_ptr(f.retty), None

        retty = self.emit_call_sequence(e.args, callee_expr=callee, line=e.line)
        return self.ret_bits(retty), self.ret_ptr(retty), None

    def gen_intrinsic(self, name, e, k):
        if name not in INTRIN:
            raise CErr(f"tanımsız fonksiyon: '{k}'", e.line)
        args = e.args
        if name == "adres":
            if len(args) != 1:
                raise CErr("adres() tek değer alır", e.line)
            a = args[0]
            if isinstance(a, Var):
                info = self.lookup_local(a.name)
                if info is None:
                    if self.r_const(a.name) is not None:
                        raise CErr("sabitin adresi alınamaz", e.line)
                    info = self.r_global(a.name, e.line)
                    if info is None:
                        f2, _ = self.r_func(a.name, e.line)
                        if f2 is not None:
                            self.X("lea_rel", RAX, zsym(f2.mod, f2.name))
                            ptys = tuple(pty for _, pty in f2.params)
                            return 64, ("f", (f2.retty, ptys)), None
                        raise CErr(f"tanımsız değişken veya fonksiyon: '{a.name}'", e.line)
                isg = info.get("global")
                if info["kind"] == "b":
                    if isg: self.X("lea_rel", RAX, info["sym"])
                    else:   self.X("lea_b", RAX, RBP, -info["off"])
                    return 64, ("b", info["bits"]), None
                if info["kind"] == "p":
                    if isg: self.X("lea_rel", RAX, info["sym"])
                    else:   self.X("lea_b", RAX, RBP, -info["off"])
                    return 64, None, None
                if info["kind"] == "arr":
                    if isg: self.X("lea_rel", RAX, info["sym"])
                    else:   self.X("lea_b", RAX, RBP, -info["off"])
                    return 64, ("b", info["bits"]), None
                if info["kind"] == "str":
                    if isg: self.X("ldg", 8, RAX, info["sym"])
                    else:   self.X("ldr", 8, RAX, RBP, -info["off"])
                    return 64, ("b", 8), None
                if info["kind"] == "struct":
                    self.X("lea_b", RAX, RBP, -info["off"])
                    return 64, ("s", info["st"].name), None
                raise CErr(f"'{a.name}' adresi alınamaz", e.line)
            if isinstance(a, Member) and isinstance(a.base, Var):
                bname = a.base.name
                if self.lookup_local(bname) is None and self.r_global(bname, e.line) is None:
                    qname = f"{bname}.{a.name}"
                    if qname not in self.globals:
                        f2, _ = self.r_func(qname, e.line)
                        if f2 is not None:
                            self.X("lea_rel", RAX, zsym(f2.mod, f2.name))
                            ptys = tuple(pty for _, pty in f2.params)
                            return 64, ("f", (f2.retty, ptys)), None
            if isinstance(a, Call):
                if isinstance(a.callee, Var):
                    f2, _ = self.r_func(a.callee.name, e.line)
                elif isinstance(a.callee, Member) and isinstance(a.callee.base, Var):
                    f2, _ = self.r_func(f"{a.callee.base.name}.{a.callee.name}", e.line)
                else:
                    f2 = None
                if f2 is None:
                    raise CErr("adres() tanımlı bir fonksiyon bekliyor", e.line)
                self.X("lea_rel", RAX, zsym(f2.mod, f2.name))
                ptys = tuple(pty for _, pty in f2.params)
                return 64, ("f", (f2.retty, ptys)), None
            if isinstance(a, (Index, Member)):
                tb, tp = self.gen_addr(a)
                if tb == 0 and tp: return 64, tp, None
                if tp is not None: return 64, None, None
                return 64, ("b", tb), None
            raise CErr("adres() bu ifadeye uygulanamaz", e.line)
        if name in ("boyut", "hiza"):
            if len(args) != 1:
                raise CErr(f"{name}() tek değer alır", e.line)
            a = args[0]
            ty = None
            if isinstance(a, TipLit):
                ty = a.ty
            elif isinstance(a, Var):
                st = self.structs.get(self.key(a.name))
                if st is not None:
                    ty = ("s", self.key(a.name))
            if ty is None:
                bits, ptr = self.static_type(a)
                val = 8 if ptr is not None else bits // 8
            elif ty[0] == "b":
                val = ty[1] // 8
            elif ty[0] in ("pb", "ps", "pf"):
                val = 8
            else:
                st = self.resolve_struct(ty[1], e.line)
                val = st.size if name == "boyut" else st.align
            self.X("mov_i", RAX, val)
            return fit_bits(val), None, "lit"
        if name in ("be", "bc"):
            if len(args) != 2:
                raise CErr(f"{name}() tam 2 parametre alır: {name}(adres, bayt)", e.line)
            _, pp, _ = self.gen_expr(args[0])
            if pp is not None and pp[0] == "f":
                raise CErr("fonksiyon pointer'ı üzerinde bayt aritmetiği yapılamaz", e.line)
            self.X("push_r", RAX)
            _, pn, _ = self.gen_expr(args[1])
            if pn is not None:
                raise CErr(f"{name}() ikinci parametresi sayısal bayt ofseti olmalı", e.line)
            self.X("movrr", RBX, RAX)
            self.X("pop_r", RAX)
            self.X("alu_rr", "add" if name == "be" else "sub", RAX, RBX)
            return 64, pp, None
        if name == "sistem":
            if not (1 <= len(args) <= 7):
                raise CErr("sistem() 1-7 değer alır", e.line)
            targets = ["rax", "rdi", "rsi", "rdx", "r10", "r8", "r9"]
            for a in args:
                self.gen_expr(a)
                self.X("push_r", RAX)
            for i in reversed(range(len(args))):
                self.X("pop_r", regno(targets[i]))
            self.X("syscall")
            return 64, None, None
        raise CErr(f"intrinsic hatası: {name}", e.line)

    def emit_div0_check(self, line):
        n = self.newlbl()
        msg = f"zera: sifira bolme hatasi ({self.src}: satir {line})\n".encode("utf-8")
        sym = f"zera_err{n}"
        self.ditems.append((sym, msg, f"{sym}: db {','.join(map(str, msg))}"))
        self.X("test_r", RBX)
        self.X("jcc_l", "z", f".Lde{n}")
        self.X("jmp_l", f".Ldc{n}")
        self.lbl(f".Lde{n}")
        self.X("mov_i", RAX, 1); self.X("mov_i", RDI, 2)
        self.X("lea_rel", RSI, sym)
        self.X("mov_i", RDX, len(msg))
        self.X("syscall")
        self.X("mov_i", RDI, 1); self.X("mov_i", RAX, 60); self.X("syscall")
        self.lbl(f".Ldc{n}")

    def emit_heap(self):
        for s in ("__zera_fl", "__zera_cur", "__zera_end"):
            self.ditems.append((s, b"\x00" * 8, f"{s}: dq 0"))
        self.fsym("__zera_alloc")
        self.X("push_r", RDI)
        self.X("alu_i", "add", RDI, 16)
        self.X("push_r", RDI)
        self.X("xor32", RAX, RAX)
        self.X("ldg", 8, RCX, "__zera_fl")
        self.lbl("za_fl")
        self.X("test_r", RCX)
        self.X("jcc_l", "z", "za_bump")
        self.X("ldr", 8, RDX, RCX, 8)
        self.X("alu_rr", "cmp", RDX, RDI)
        self.X("jcc_l", "ae", "za_take")
        self.X("movrr", RAX, RCX)
        self.X("ldr", 8, RCX, RCX, 0)
        self.X("jmp_l", "za_fl")
        self.lbl("za_take")
        self.X("ldr", 8, RDX, RCX, 0)
        self.X("test_r", RAX)
        self.X("jcc_l", "z", "za_takehead")
        self.X("str", 8, RAX, 0, RDX)
        self.X("jmp_l", "za_got")
        self.lbl("za_takehead")
        self.X("stg", 8, RDX, "__zera_fl")
        self.X("jmp_l", "za_got")
        self.lbl("za_bump")
        self.X("ldg", 8, RCX, "__zera_cur")
        self.X("test_r", RCX)
        self.X("jcc_l", "z", "za_chunk")
        self.X("movrr", RDX, RCX)
        self.X("alu_rr", "add", RDX, RDI)
        self.X("cmpg", RDX, "__zera_end")
        self.X("jcc_l", "a", "za_chunk")
        self.X("stg", 8, RDX, "__zera_cur")
        self.X("jmp_l", "za_got")
        self.lbl("za_chunk")
        self.X("mov_i", RSI, 1048576)
        self.X("alu_rr", "cmp", RDI, RSI)
        self.X("jcc_l", "be", "za_sz")
        self.X("movrr", RSI, RDI)
        self.lbl("za_sz")
        self.X("mov_i", RAX, 9)
        self.X("xor32", RDI, RDI)
        self.X("mov32_i", RDX, 3)
        self.X("mov32_i", R10, 0x22)
        self.X("mov_i", R8, -1)
        self.X("xor32", R9, R9)
        self.X("syscall")
        self.X("push_r", RAX)
        self.X("mov_i", RSI, 1048576)
        self.X("ldr", 8, RDX, RSP, 8)
        self.X("alu_rr", "cmp", RDX, RSI)
        self.X("jcc_l", "be", "za_z2")
        self.X("movrr", RSI, RDX)
        self.lbl("za_z2")
        self.X("add_rm", RSI, RSP, 0)
        self.X("stg", 8, RSI, "__zera_end")
        self.X("ldr", 8, RDX, RSP, 8)
        self.X("lea_rr", RSI, RAX, RDX)
        self.X("stg", 8, RSI, "__zera_cur")
        self.X("ldr", 8, RCX, RSP, 0)
        self.X("pop_r", RAX)
        self.X("jmp_l", "za_got")
        self.lbl("za_got")
        self.X("ldr", 8, RDX, RSP, 0)
        self.X("str", 8, RCX, 8, RDX)
        self.X("alu_i", "add", RSP, 16)
        self.X("lea_b", RAX, RCX, 16)
        self.X("ret")
        self.fsym("__zera_free")
        self.X("lea_b", RAX, RDI, -16)
        self.X("ldg", 8, RDX, "__zera_fl")
        self.X("str", 8, RAX, 0, RDX)
        self.X("stg", 8, RAX, "__zera_fl")
        self.X("ret")

    # ---- +a: NASM metni ----
    def to_asm(self):
        lines = [f"; Zera derleyici {VERSION} — kaynak: {self.src}",
                 f"; mod: {MODES[self.mode]}", "", "global _start", "", "section .text"]
        for it in self.items:
            if it[0] == "fsym": lines.append(f"{it[1]}:")
            elif it[0] == "lbl": lines.append(f"{it[1]}:")
            elif it[0] == "cmt": lines.append(f"; {it[1]}")
            else:
                s = txt_op(it)
                if s: lines.append("    " + s)
        if self.ditems:
            lines += ["", "section .data"]
            for sym, payload, nasmline in self.ditems:
                lines.append(nasmline)
        return "\n".join(lines) + "\n"

    # ---- +b: baytlar → ELF64 ----
    def to_elf(self):
        buf = bytearray(); relocs = []
        fsyms = {}; labels = {}
        for it in self.items:
            if it[0] == "fsym": fsyms[it[1]] = len(buf); continue
            if it[0] == "lbl": labels[it[1]] = len(buf); continue
            if it[0] == "cmt": continue
            res = enc(it)
            if isinstance(res, tuple):
                code, target = res
                buf += code
                relocs.append((len(buf) - 4, target))
            else:
                buf += res
        dblob = bytearray(); dsyms = {}; drelocs = []
        for sym, payload, _ in self.ditems:
            dsyms[sym] = len(dblob)
            if isinstance(payload, tuple) and payload[0] == "ptr":
                drelocs.append((len(dblob), payload[1]))
                dblob += b"\x00" * 8
            else:
                dblob += payload
        if "_start" not in fsyms:
            raise CErr("iç hata: _start yok", 0)
        _, d_off, text_vaddr = build_elf(bytes(buf), bytes(dblob), fsyms["_start"])
        data_vaddr = BASE_VADDR + d_off if dblob else 0
        text = bytearray(buf)
        for off, target in relocs:
            if target in fsyms: tv = text_vaddr + fsyms[target]
            elif target in labels: tv = text_vaddr + labels[target]
            elif target in dsyms: tv = data_vaddr + dsyms[target]
            else:
                raise CErr(f"çözümlenemeyen sembol: '{target}'", 0)
            struct.pack_into("<i", text, off, tv - (text_vaddr + off + 4))
        data = bytearray(dblob)
        for off, target in drelocs:
            if target not in dsyms:
                raise CErr(f"çözümlenemeyen veri sembolü: '{target}'", 0)
            struct.pack_into("<Q", data, off, data_vaddr + dsyms[target])
        elf, _, _ = build_elf(bytes(text), bytes(data), fsyms["_start"])
        return elf

# ---------------- CLI ----------------

def usage():
    print(f"""Zera Derleyici {VERSION} — Faz 3D: doğrudan ELF64

Kullanım:
    python3 zera.py [çıktı] [mod] kaynak.zr [-o çıktı_adı]

Çıktı:
    +b    doğrudan ELF64 binary (NASM/ld KULLANMAZ)
    +a    x86-64 NASM assembly (.s) — karşılaştırmalı doğrulama için
Mod:
    -d    performans (debug kapalı, GC kapalı)  [varsayılan]
    -k    debug + GC
    -dg   debug kapalı, GC açık""")

def parse_args(argv):
    out_kind, mode, src, out = "b", "d", None, None
    i = 0
    while i < len(argv):
        a = argv[i]
        if a == "+b": out_kind = "b"
        elif a == "+a": out_kind = "a"
        elif a == "-d": mode = "d"
        elif a == "-k": mode = "k"
        elif a == "-dg": mode = "dg"
        elif a == "-o":
            i += 1
            if i >= len(argv): die("'-o' için çıktı adı gerekli")
            out = argv[i]
        elif a in ("-h", "--yardim"):
            usage(); sys.exit(0)
        elif a.startswith("+") or a.startswith("-"):
            die(f"bilinmeyen seçenek: {a}")
        else:
            if src is not None: die("yalnızca tek kaynak dosya verilebilir")
            src = a
        i += 1
    if src is None:
        usage(); die("kaynak dosya belirtilmedi")
    return out_kind, mode, src, out

def main():
    argv = sys.argv[1:]
    if not argv:
        usage(); return 1
    out_kind, mode, src, out = parse_args(argv)
    if not os.path.isfile(src):
        die(f"kaynak dosya bulunamadı: {src}")
    try:
        with open(src, "r", encoding="utf-8") as f:
            text = f.read()
        tops = []
        seen = {os.path.realpath(src)}
        modname = os.path.splitext(os.path.basename(src))[0]
        Parser(tokenize(text, src), src, seen, tops, modname).parse_program()
        gen = CodeGen(mode, src)
        gen.generate(tops)
    except CErr as e:
        print(f"{src}:{e.line}: hata: {e.msg}", file=sys.stderr)
        return 1

    base = os.path.splitext(src)[0]
    if out is None:
        asm_path, bin_path = base + ".s", base
    elif out_kind == "a":
        asm_path, bin_path = out, out
    else:
        asm_path, bin_path = out + ".s", out

    with open(asm_path, "w", encoding="utf-8") as f:
        f.write(gen.to_asm())

    print(f"[zera] kaynak : {src}")
    print(f"[zera] mod     : {mode} — {MODES[mode]}")
    if out_kind == "a":
        print(f"[zera] çıktı   : assembly → {asm_path}")
        return 0
    try:
        elf = gen.to_elf()
    except CErr as e:
        print(f"{src}: hata: {e.msg}", file=sys.stderr)
        return 1
    with open(bin_path, "wb") as f:
        f.write(elf)
    os.chmod(bin_path, 0o755)
    print(f"[zera] çıktı   : ELF64 → {bin_path}  (NASM/ld KULLANILMADI)")
    print(f"[zera] not     : assembly karşılaştırma için: {asm_path}")
    return 0

if __name__ == "__main__":
    sys.exit(main())
