#!/usr/bin/env bash
set -u

ZERA_BIN="${1:-./zera-bin-f6}"
KOK="$(pwd)"
TDIR="$(mktemp -d /tmp/zera_hepsi.XXXXXX)"
trap 'rm -rf "$TDIR" /tmp/zera_cg_test' EXIT

if [[ ! -x "$ZERA_BIN" ]]; then
  echo "HATA: Calistirilabilir derleyici bulunamadi: $ZERA_BIN"
  exit 1
fi

PASS=0
FAIL=0

ok()   { echo "PASS [$1]"; PASS=$((PASS + 1)); }
fail() { echo "FAIL [$1]: $2"; FAIL=$((FAIL + 1)); }

run_reg() {
  local name="$1"
  local expected_rc="$2"
  local src="${KOK}/${name}.zr"
  local out="${TDIR}/${name}"

  if [[ ! -f "$src" ]]; then
    fail "$name" "kaynak dosya yok: $src"
    return
  fi
  if ! err=$("$ZERA_BIN" "$src" -o "$out" 2>&1); then
    fail "$name" "derleme hatasi: $(echo "$err" | tail -n 1)"
    return
  fi
  "$out" >/dev/null 2>&1
  local rc=$?
  if [[ "$rc" -eq "$expected_rc" ]]; then
    ok "$name"
  else
    fail "$name" "cikis kodu=$rc (beklenen $expected_rc)"
  fi
}

run_mod_pos() {
  local name="$1"
  local src="$2"
  local out="${TDIR}/${name}_bin"

  if ! err=$(timeout 5 "$ZERA_BIN" -kok "$TDIR" "$src" -o "$out" 2>&1); then
    fail "$name" "derleme hatasi: $(echo "$err" | tail -n 1)"
    return
  fi
  "$out" >/dev/null 2>&1
  local rc=$?
  if [[ "$rc" -eq 0 ]]; then
    ok "$name"
  else
    fail "$name" "cikis kodu=$rc (beklenen 0)"
  fi
}

run_mod_neg() {
  local name="$1"
  local code="$2"
  local src="${TDIR}/neg_${name}.zr"
  local out="${TDIR}/neg_${name}_bin"

  printf '%s\n' "$code" > "$src"
  if timeout 5 "$ZERA_BIN" -kok "$TDIR" "$src" -o "$out" >/dev/null 2>&1; then
    fail "$name" "derlenmemeliydi"
  else
    ok "$name"
  fi
}

echo "=== Zera Test Paketi ($ZERA_BIN) ==="

echo "--- 1) Regresyon testleri ---"
if "$ZERA_BIN" "${KOK}/test_codegen.zr" -o "${TDIR}/test_codegen" >/dev/null 2>&1 \
  && "${TDIR}/test_codegen" >/dev/null 2>&1; then
  if [[ -x /tmp/zera_cg_test ]]; then
    /tmp/zera_cg_test >/dev/null 2>&1
    rc_cg=$?
    if [[ "$rc_cg" -eq 42 ]]; then
      ok "test_codegen"
    else
      fail "test_codegen" "zera_cg_test=$rc_cg (beklenen 42)"
    fi
  else
    fail "test_codegen" "/tmp/zera_cg_test uretilmedi"
  fi
else
  fail "test_codegen" "derleme veya calistirma hatasi"
fi

run_reg "test_dogrula" 0
run_reg "test_elf" 0
run_reg "test_lexer" 0
run_reg "test_parser" 0
run_reg "test_kuant" 0

cat > "$TDIR/test_kaydir.zr" <<'Z'
fonk b32 ana()
    eger (1 // 4) != 16
        dondur 1
    son
    eger (u(255) \\ 4) != 15
        dondur 2
    son
    neg: b64 = 0 - 16
    eger (i(neg) \\ 2) != (0 - 4)
        dondur 3
    son
    eger (u(neg) \\ 60) != 15
        dondur 4
    son
    b1: b64 = 128
    eger (i(b1 // 56) \\ 56) != (0 - 128)
        dondur 5
    son
    b2: b64 = 32768
    eger (i(b2 // 48) \\ 48) != (0 - 32768)
        dondur 6
    son
    b4: b64 = 2147483648
    eger (i(b4 // 32) \\ 32) != (0 - 2147483648)
        dondur 7
    son
    dondur 0
son
Z
run_mod_pos "test_kaydir" "$TDIR/test_kaydir.zr"

echo "--- 2) Modul sistemi pozitif testleri ---"
mkdir -p "$TDIR/a" "$TDIR/b" "$TDIR/alt"

cat > "$TDIR/alt/ic.zr" <<'Z'
umumi fonk b64 gizli_toplam()
    dondur 5
son
Z

cat > "$TDIR/a/yardim.zr" <<'Z'
ekle "alt/ic"
umumi sabit ACIK_SAB = 10
sabit GIZLI_SAB = 99
umumi sayac: b64 = 3
mahrem gizli_sayac: b64 = 77
umumi kume Renk
    KIRMIZI = 2
    MAVI = 4
son
kume GizliKume
    X = 1
son
umumi yapi Kutu
    deger: b64
son
yapi GizliYapi
    deger: b64
son
umumi fonk b64 deger()
    dondur 10 + ic.gizli_toplam()
son
fonk b64 gizli_fn()
    dondur 88
son
Z

cat > "$TDIR/b/yardim.zr" <<'Z'
umumi fonk b64 deger()
    dondur 20
son
Z

cat > "$TDIR/poz_modul.zr" <<'Z'
ekle ay = "a/yardim"
ekle by = "b/yardim"
fonk b32 ana()
    k: ay.Kutu
    k.deger = ay.sayac
    ay.sayac = 4
    fp = adres(ay.deger)
    top: b64 = ay.deger() + by.deger() + ay.ACIK_SAB + ay.Renk.MAVI + k.deger + ay.sayac + fp()
    eger top == 15 + 20 + 10 + 4 + 3 + 4 + 15
        dondur 0
    son
    dondur b32(top)
son
Z
run_mod_pos "poz_modul" "$TDIR/poz_modul.zr"

cat > "$TDIR/lib.zr" <<'Z'
umumi sayac: b64 = 41
mahrem gizli_sayac: b64 = 99
umumi yapi AcikYapi
    x: b64
son
yapi GizliYapi
    x: b64
son
umumi fonk b64 acik_fn()
    dondur 7
son
Z

cat > "$TDIR/poz_addr.zr" <<'Z'
ekle l = "lib"
yapi Sarma
    a: *l.AcikYapi
son
fonk b64 oku_x(p: *l.AcikYapi)
    dondur p.x
son
fonk b32 ana()
    p: *b64 = adres(l.sayac)
    p.b64 = p.b64 + 1
    k: l.AcikYapi
    k.x = l.sayac
    s: Sarma
    s.a = adres(k)
    eger oku_x(s.a) == 42 ve l.acik_fn() == 7
        dondur 0
    son
    dondur 1
son
Z
run_mod_pos "poz_addr" "$TDIR/poz_addr.zr"

cat > "$TDIR/poz_golge.zr" <<'Z'
ekle l = "lib"
fonk b32 ana()
    sayac: b64 = 10
    eger sayac == 10 ve l.sayac == 41
        dondur 0
    son
    dondur 1
son
Z
run_mod_pos "poz_golge" "$TDIR/poz_golge.zr"

cat > "$TDIR/cyc_a.zr" <<'Z'
ekle "cyc_b"
umumi fonk b64 a_deger()
    dondur 1
son
Z
cat > "$TDIR/cyc_b.zr" <<'Z'
ekle "cyc_a"
umumi fonk b64 b_deger()
    dondur 2
son
Z
cat > "$TDIR/poz_cyc.zr" <<'Z'
ekle "cyc_a"
fonk b32 ana()
    eger cyc_a.a_deger() == 1
        dondur 0
    son
    dondur 1
son
Z
run_mod_pos "poz_cyc" "$TDIR/poz_cyc.zr"

cat > "$TDIR/sab_lib.zr" <<'Z'
sabit KAPS_GIZLI[izinli] = 77
umumi sabit KAPS_UMUMI[izinli] = 88
umumi sabit DUZ_UMUMI = 11
sabit DUZ_GIZLI = 22
fonk b64 izinli()
    dondur KAPS_GIZLI + KAPS_UMUMI + DUZ_GIZLI
son
umumi fonk b64 calistir()
    dondur izinli()
son
Z
cat > "$TDIR/poz_sabit.zr" <<'Z'
ekle l = "sab_lib"
fonk b32 ana()
    eger l.calistir() == 77 + 88 + 22 ve l.DUZ_UMUMI == 11
        dondur 0
    son
    dondur 1
son
Z
run_mod_pos "poz_sabit" "$TDIR/poz_sabit.zr"

echo "--- 3) Modul sistemi negatif testleri ---"
run_mod_neg "mahrem_fonk" $'ekle m = "a/yardim"\nfonk b32 ana()\n    dondur b32(m.gizli_fn())\nson'
run_mod_neg "mahrem_fn_adres" $'ekle m = "a/yardim"\nfonk b32 ana()\n    p = adres(m.gizli_fn)\n    dondur 0\nson'
run_mod_neg "mahrem_yapi" $'ekle m = "a/yardim"\nfonk b32 ana()\n    x: m.GizliYapi\n    dondur 0\nson'
run_mod_neg "mahrem_yapi_boyut" $'ekle m = "a/yardim"\nfonk b32 ana()\n    dondur b32(boyut(m.GizliYapi))\nson'
run_mod_neg "mahrem_kume" $'ekle m = "a/yardim"\nfonk b32 ana()\n    dondur b32(m.GizliKume.X)\nson'
run_mod_neg "mahrem_sabit" $'ekle m = "a/yardim"\nfonk b32 ana()\n    dondur b32(m.GIZLI_SAB)\nson'
run_mod_neg "mahrem_global_oku" $'ekle m = "a/yardim"\nfonk b32 ana()\n    dondur b32(m.gizli_sayac)\nson'
run_mod_neg "mahrem_global_yaz" $'ekle m = "a/yardim"\nfonk b32 ana()\n    m.gizli_sayac = 1\n    dondur 0\nson'
run_mod_neg "oneksiz_yapi" $'ekle m = "a/yardim"\nfonk b32 ana()\n    x: Kutu\n    dondur 0\nson'
run_mod_neg "oneksiz_kume" $'ekle m = "a/yardim"\nfonk b32 ana()\n    dondur b32(Renk.KIRMIZI)\nson'
run_mod_neg "gecisli_ekle_sizintisi" $'ekle m = "a/yardim"\nfonk b32 ana()\n    dondur b32(ic.gizli_toplam())\nson'
run_mod_neg "tekrar_takma_ad" $'ekle "a/yardim"\nekle "b/yardim"\nfonk b32 ana()\n    dondur 0\nson'
run_mod_neg "adres_mahrem_global" $'ekle l = "lib"\nfonk b32 ana()\n    p = adres(l.gizli_sayac)\n    dondur 0\nson'
run_mod_neg "yapi_alani_mahrem_tip" $'ekle l = "lib"\nyapi Kotu\n    g: *l.GizliYapi\nson\nfonk b32 ana()\n    dondur 0\nson'
run_mod_neg "param_tipi_mahrem" $'ekle l = "lib"\nfonk b32 f(g: *l.GizliYapi)\n    dondur 0\nson\nfonk b32 ana()\n    dondur 0\nson'
run_mod_neg "donus_tipi_mahrem" $'ekle l = "lib"\nfonk *l.GizliYapi f()\n    dondur bos\nson\nfonk b32 ana()\n    dondur 0\nson'
run_mod_neg "dis_kaps_gizli" $'ekle l = "sab_lib"\nfonk b64 izinli()\n    dondur l.KAPS_GIZLI\nson\nfonk b32 ana()\n    dondur b32(izinli())\nson'
run_mod_neg "dis_kaps_umumi" $'ekle l = "sab_lib"\nfonk b64 izinli()\n    dondur l.KAPS_UMUMI\nson\nfonk b32 ana()\n    dondur b32(izinli())\nson'
run_mod_neg "dis_duz_gizli" $'ekle l = "sab_lib"\nfonk b32 ana()\n    dondur b32(l.DUZ_GIZLI)\nson'
run_mod_neg "ic_yanlis_fonk" $'sabit S[izinli] = 9\nfonk b64 izinli()\n    dondur S\nson\nfonk b32 ana()\n    dondur b32(S)\nson'

echo "--- 4) Coklu donus (RAX/RDX) testleri ---"
CD_DIR="$TDIR/cd"
mkdir -p "$CD_DIR"

cat > "$CD_DIR/yardim.zr" <<'Z'
umumi yapi GizliKutu
    deger: b64
son

mahrem yapi IcKutu
    x: b64
son

umumi fonk (b64, b32) dis_bol(a: b64, b: b64)
    eger b == 0
        dondur 0, 1
    son
    q: b64 = u(a) / u(b)
    dondur q, 0
son

mahrem fonk (b64, b32) ic_cift(x: b64)
    dondur x + 1, 2
son

umumi fonk (*IcKutu, b32) sizinti_ret2()
    dondur bos, 0
son

umumi fonk (b32, *IcKutu) sizinti_ret2_ikinci()
    dondur 0, bos
son

umumi fonk *IcKutu sizinti_ret1()
    dondur bos
son
Z

cat > "$CD_DIR/test_coklu_donus.zr" <<'Z'
ekle y = "yardim"

mahrem g_q: b64 = 0
mahrem g_err: b32 = 0

umumi yapi Kutu
    a: b64
    kod: b32
son

mahrem fonk (b64, b32) bol_guvenli(a: b64, b: b64)
    eger b == 0
        dondur 0, 1
    son
    q: b64 = u(a) / u(b)
    r: b64 = u(a) - q * u(b)
    eger r == 0
        dondur q, 0
    son
    dondur q, 2
son

mahrem fonk (b8, b16) dar_don(x: b64)
    dondur x, x + 0x10000
son

mahrem fonk (*Kutu, b32) kutu_al(v: b64)
    eger v == 0
        dondur bos, 9
    son
    k: *Kutu = yeni Kutu
    k.a = v
    k.kod = 7
    dondur k, 0
son

mahrem fonk (b64, b32) yedi_arg(a: b64, b: b64, c: b64, d: b64, e: b64, f: b64, g: b64)
    dondur a + b + c + d + e + f + g, g - a
son

mahrem fonk (b64, b32) param_ez_test(p1: b64, p2: b32)
    p1, p2 = bol_guvenli(p1, 4)
    dondur p1, p2
son

mahrem fonk (b64, b32) rec_say(n: b64)
    eger n == 0
        dondur 0, 0
    son
    t, adim = rec_say(n - 1)
    dondur t + n, adim + 1
son

mahrem fonk (b64, b32) erken_dongu(lim: b64)
    i: b64 = 0
    dongu
        eger i == lim
            dondur i * 3, 5
        son
        i = i + 1
    son
son

mahrem fonk (b64, b32) ortuk_sifir()
    x: b64 = 123
son

mahrem fonk b32 tek_don()
    dondur 77
son

mahrem fonk b32 ana()
    -- 1) Cikarimli yeni degiskenler + erken donus
    q, e = bol_guvenli(20, 5)
    eger q != 4 veya e != 0
        dondur 1
    son
    q2, e2 = bol_guvenli(20, 0)
    eger q2 != 0 veya e2 != 1
        dondur 2
    son
    q3, e3 = bol_guvenli(22, 5)
    eger q3 != 4 veya e3 != 2
        dondur 3
    son

    -- 2) Acik tipli cift bildirim
    q4: b64, e4: b32 = bol_guvenli(42, 6)
    eger q4 != 7 veya e4 != 0
        dondur 4
    son

    -- 3) '_' ile atlama (cikarimli ve acik tipli)
    q5, _ = bol_guvenli(100, 7)
    eger q5 != 14
        dondur 5
    son
    _, e5 = bol_guvenli(100, 0)
    eger e5 != 1
        dondur 6
    son
    _, _ = bol_guvenli(10, 2)
    q6: b64, _: b32 = bol_guvenli(15, 4)
    eger q6 != 3
        dondur 7
    son

    -- 4) b8/b16 donus maskeleme
    m1, m2 = dar_don(0x123456)
    eger m1 != 0x56 veya m2 != 0x3456
        dondur 8
    son

    -- 5) Pointer + hata kodu ve mevcut degisken guncelleme
    kp, ke = kutu_al(99)
    eger ke != 0 veya kp == bos veya kp.a != 99 veya kp.kod != 7
        dondur 9
    son
    kp.a, kp.kod = bol_guvenli(35, 6)
    eger kp.a != 5 veya kp.kod != 2
        dondur 10
    son
    birak kp
    kp, ke = kutu_al(0)
    eger ke != 9 veya kp != bos
        dondur 11
    son

    -- 6) Global hedefler
    g_q, g_err = bol_guvenli(50, 0)
    eger g_q != 0 veya g_err != 1
        dondur 12
    son
    g_q, g_err = bol_guvenli(50, 10)
    eger g_q != 5 veya g_err != 0
        dondur 13
    son

    -- 7) >6 parametre + parametre yuvasina yazma
    ys, yf = yedi_arg(1, 2, 3, 4, 5, 6, 7)
    eger ys != 28 veya yf != 6
        dondur 14
    son
    pp, pe = param_ez_test(29, 0)
    eger pp != 7 veya pe != 2
        dondur 15
    son

    -- 8) Ozyineleme + dongu ici erken donus + ortuk (0, 0)
    rt, ra = rec_say(10)
    eger rt != 55 veya ra != 10
        dondur 16
    son
    et, ee = erken_dongu(6)
    eger et != 18 veya ee != 5
        dondur 17
    son
    oz1, oz2 = ortuk_sifir()
    eger oz1 != 0 veya oz2 != 0
        dondur 18
    son

    -- 9) Capraz modul cift donus
    dq, de = y.dis_bol(81, 9)
    eger dq != 9 veya de != 0
        dondur 19
    son
    dq, de = y.dis_bol(81, 0)
    eger dq != 0 veya de != 1
        dondur 20
    son

    -- 10) Tek donuslu fonksiyon regresyonu
    eger tek_don() != 77
        dondur 21
    son

    dondur 0
son
Z

if err=$("$ZERA_BIN" -kok "$CD_DIR" "$CD_DIR/test_coklu_donus.zr" -o "$CD_DIR/test_cd" 2>&1); then
  "$CD_DIR/test_cd" >/dev/null 2>&1
  rc=$?
  if [[ "$rc" -eq 0 ]]; then
    ok "poz_coklu_donus"
  else
    fail "poz_coklu_donus" "cikis kodu=$rc (beklenen 0)"
  fi
else
  fail "poz_coklu_donus" "derleme hatasi: $(echo "$err" | tail -n 1)"
fi

run_cd_neg() {
  local name="$1"
  local body="$2"
  local expected="$3"
  local src_f="$CD_DIR/neg_${name}.zr"
  local out_f="$CD_DIR/neg_${name}"
  local err_f="$CD_DIR/neg_${name}.err"
  printf "%s\n" "$body" > "$src_f"
  if "$ZERA_BIN" -kok "$CD_DIR" "$src_f" -o "$out_f" >/dev/null 2>"$err_f"; then
    fail "$name" "derleme hatasi bekleniyordu"
  else
    local line
    line="$(head -n 1 "$err_f")"
    if [[ -n "$expected" && "$line" != *"$expected"* ]]; then
      fail "$name" "yanlis hata: $line (beklenen: $expected)"
    else
      ok "$name"
    fi
  fi
}

run_cd_neg "cd_tek_hedef_atama" $'mahrem fonk (b64, b32) f()\n    dondur 1, 2\nson\nmahrem fonk b32 ana()\n    x = f()\n    dondur 0\nson' "cift donuslu fonksiyon iki hedefe atanmali"
run_cd_neg "cd_deyim_yutma" $'mahrem fonk (b64, b32) f()\n    dondur 1, 2\nson\nmahrem fonk b32 ana()\n    f()\n    dondur 0\nson' "cift donuslu fonksiyon iki hedefe atanmali"
run_cd_neg "cd_ifade_yutma" $'mahrem fonk (b64, b32) f()\n    dondur 1, 2\nson\nmahrem fonk b32 ana()\n    x: b64 = f() + 1\n    dondur 0\nson' "cift donuslu fonksiyon iki hedefe atanmali"
run_cd_neg "cd_tek_donuslu_cift_atama" $'mahrem fonk b64 f()\n    dondur 1\nson\nmahrem fonk b32 ana()\n    a, b = f()\n    dondur 0\nson' "fonksiyon tek deger donduruyor"
run_cd_neg "cd_tek_fonda_cift_dondur" $'mahrem fonk b64 f()\n    dondur 1, 2\nson\nmahrem fonk b32 ana()\n    dondur 0\nson' "tek donuslu fonksiyondan 2 deger dondurulemez"
run_cd_neg "cd_cift_fonda_tek_dondur" $'mahrem fonk (b64, b32) f()\n    dondur 1\nson\nmahrem fonk b32 ana()\n    dondur 0\nson' "bu fonksiyon 2 deger dondurmeli"
run_cd_neg "cd_uc_dondur" $'mahrem fonk (b64, b32) f()\n    dondur 1, 2, 3\nson\nmahrem fonk b32 ana()\n    dondur 0\nson' "en fazla 2 donus degeri desteklenir"
run_cd_neg "cd_cagri_olmayan_sag" $'mahrem fonk b32 ana()\n    a, b = 10\n    dondur 0\nson' "cift atama sag tarafi fonksiyon cagrisi olmali"
run_cd_neg "cd_mahrem_cift_fonk" $'ekle y = "yardim"\nmahrem fonk b32 ana()\n    a, b = y.ic_cift(5)\n    dondur 0\nson' "mahrem fonksiyona erisilemez"
run_cd_neg "cd_mahrem_ret1_tip" $'ekle y = "yardim"\nmahrem fonk b32 ana()\n    p = y.sizinti_ret1()\n    dondur 0\nson' "mahrem donus tipine erisilemez"
run_cd_neg "cd_mahrem_ret2_tip_ilk" $'ekle y = "yardim"\nmahrem fonk b32 ana()\n    p, e = y.sizinti_ret2()\n    dondur 0\nson' "mahrem donus tipine erisilemez"
run_cd_neg "cd_mahrem_ret2_tip_ikinci" $'ekle y = "yardim"\nmahrem fonk b32 ana()\n    e, p = y.sizinti_ret2_ikinci()\n    dondur 0\nson' "mahrem donus tipine erisilemez"
run_cd_neg "cd_fn_ptr_cift" $'mahrem fonk (b64, b32) f()\n    dondur 1, 2\nson\nmahrem fonk b32 ana()\n    fp: *fonk b64(b64) = adres(f)\n    a, b = fp(1)\n    dondur 0\nson' "fonksiyon isaretcisi cift donus v1"

echo "=== OZET: PASS=$PASS FAIL=$FAIL ==="
[[ "$FAIL" -eq 0 ]]
