# ZERA.md — Proje Hafızası
Güncelleme kuralı: yeni olay → `cat >> ZERA.md` (Günlük bölümüne);
durum değişikliği → `sed -i` (tek satır). Tam yeniden yazım YOK.

## A — Kilitli kararlar
- Kaynak: .zr | Giriş: fonk ... ana() ... son | dondur | dongu+kir/devam (dondur her zaman fonksiyon dönüşü)
- Türler: b8/b16/b32/b64 ham bit, wrap-around, literal min-fit; kN beklemede
- Pointer: ham b64 + *bN/*Yapi yorum katmanı; p[i] eleman tabanlı; p+n/p-n yok; be(p,n)/bc(p,n) bayt, p-q fark, adres(p[n]) eleman
- Heap: yeni/birak; GC runtime özelliği (-k/-dg), dil semantiği değil
- Modül: ekle [ad =] "kok/yol" → yol.zr; -kok <dizin>; modul.sembol (ön eksiz/geçişli yok); umumi/mahrem (5 türde zorunlu); kume; sabit; unsafe (etkisiz, rezerve)
- Intrinsics: adres / boyut / hiza / be / bc / sistem(no, a1..a6)
- Modlar: -d (varsayılan) / -k / -dg; çıktılar: +a (NASM, karşılaştırma) / +b (ELF64 doğrudan)
- ABI: SysV ilk 6 kayıt, rax dönüş; iç ABI stack-machine
- ELF: ET_EXEC, 1-2 PT_LOAD (RX 0x400000 / RW sayfa hizalı), section table yok, iç reloc
- Semboller: zera_{mod}__{name}, zera_g_{mod}__{name}

## Faz durumu
- Faz 3A: TAMAM (+b kendi ELF64; mini/wrap/test yeşil; +a eşleşme kriteri)
- Faz 1: io.zr TAMAM (ac/oku/yaz/kapat/uzunluk_sifira/yol_sifirli; izin param)
- Faz 1: core/io.zr, core/string.zr, core/memory.zr TAMAM
- Faz 4: compiler/lexer.zr, compiler/parser.zr, compiler/enc.zr, compiler/elf.zr, compiler/codegen.zr, compiler/zera.zr TAMAM (zera-bin-f5, self-host sabit nokta)
- Hedef: Faz 4 bootstrap TAMAM (Python dışı zera-bin-f5) → sonraki: Faz 5 (Linear Scan IR, RAX/RDX, CTFE+.rodata, k32/k64)

## Derleyici dersleri (elf.zr / compiler.zr birim test listesi)
1. Modül dönüşümünde tanım envanteri (Tok/ARGREGS/R8-R15 kaybı)
2. Op API tek birim: BAYT (str/ldg/stg/ldmm'de bits//8)
3. REX prefix OPCODE'TAN ÖNCE (ldg, cmpg, lea_rel, ldzx, lea_b, lea_rr, add_rm — 7 dal)
4. bN maskeleme 32-bit op'la (and eax) — 64-bit imm32 sign-extend tuzağı
5. Fonksiyon üretimi GÖVDE-ÖNCE: prologue, frame bilindikten sonra yazılır
6. ELF layout tek noktadan: hdrsz phnum'a göre (data'sız dosyada 56B kayma)
7. Syscall sarmalayıcı tüm argümanları taşır (open mode=0 → 000 izinli dosya)
8. NASM imm8/short-jump kısaltmaları bayt düzeyinde zararsız fark üretir
9. x86-64 imul_rr (0F AF): hedef ModRM.reg/REX.R, kaynak rm/REX.B; imul_i (69): REX.R biti verilir

## Regresyon testleri
mini=42 | wrap=0 (b32 wrap) | test=42 + "Zera!" | faz1=0 + /tmp/zera_f1.dat (644, 23B)
+a ile +b exit-code eşitliği = Faz 3A kabul kriteri

## Bekleyen C kararları
widen; (ve/veya kısa devre v0.6.0 ile aktif)
hata temsili; struct-by-value;
volatile/atomik/inline-asm | Faz 5 kilitli: Linear Scan IR, RAX/RDX çoklu dönüş+hata, monotonik dosya ayarı, saf CTFE+.rodata, IEEE-754 k32/k64 + ayrı AI düşük bit

## Günlük
- [FAZ-3A] +b doğrudan ELF64; REX sırası + gövde-önce frame + hdrsz düzeltmeleri; mini/wrap/test yeşil
- [FAZ-1] io.zr tamam; faz1 exit=0, dosya 644/23B; mode parametresi eklendi
- [Faz1-string] string.zr eklendi: sayi_yaz ÇÖP çıktı (exit=0) — debug sürüyor
- [FAZ-3B] zera.py v0.4.0: encoder/ABI düzeltmeleri, yapi pointer alanları, s.uzunluk, ; // \\ ~, explicit i()/u(), kir/devam, blok kapsamı
- [FAZ-3C] zera.py v0.5.0: *fonk pointer (adres/çağrı), ölçekli p+n/p-n, SysV >6 param stack ABI
- [FAZ-1] core/string.zr (u() + ; düzeltmesi, esit_mi kir + esit_uzunluk) ve core/memory.zr (kop/dlr/sfa/karsi) tamam; test_dogrula exit=0
- [FAZ-3D] zera.py v0.6.0: string literallerine gizli \0 + modül arama sırası (yerel dizin -> kök dizin)
- [FAZ-4] compiler/lexer.zr tamam; test_lexer exit=0 (15 token, hex/bin/anahtar/tip/işleç doğrulandı)
- [FAZ-4] zera.py imul_rr (ModRM reg/rm ters) ve imul_i (REX.R) düzeltildi — Ders 9
- [FAZ-4] compiler/enc.zr + compiler/elf.zr doğrulandı: test_elf -> /tmp/zera_ilk_elf ("Merhaba Zera ELF64!", exit=42, 2 PT_LOAD, entry=0x4000b0, RIP-reloc=0x401000)
- [FAZ-4] zera.py v0.7.0: be(p,n)/bc(p,n) intrinsics, p-q bayt farkı, p+n/p-n kaldırıldı, dondur tek anlamlı fonksiyon dönüşü
- [FAZ-4] compiler/parser.zr tamam; test_parser exit=0 (ekle, kapsamlı sabit, kume, yapi, umumi fonk, gruplu param, *fonk, be/bc, yeni/birak)
- [FAZ-4] zera-bin-f5 bootstrap sabit nokta (118264B): kök-göreli ekle [ad =] "yol", -kok <dizin>, aynı dosya adlı modül ayrımı, 5 sembol türünde zorunlu umumi/mahrem denetimi, global fallback temizliği; 5 regresyon + modül pozitif/negatif + döngüsel ekle testleri yeşil
- [M-DILI] Zera = M'nin sıfır-bağımlılıklı devamı; not edilen fikirler (palette, adaptive group sizes, +b tabloları, residual, min-value base, group descriptor, outlier, on-the-fly decode) çekirdek dışı core/ sayısal kütüphane hedefi olarak korundu
- [FAZ-4/KUANT] core/kuant.zr + test_kuant.zr eklendi (zera-bin-f5 ile Kuant v1 OK!, exit=0): BTablo (16B, B8_U/B16_U/B32_U/B64_U), GrupTanim (32B), 12B aykırı çifti, ham kip, kayıplı kip, negatif taban, 1/2/4B işaretli artık, tek sayılı grup dolgu ve sınır red testleri geçti
