#!/usr/bin/env bash
set -u

ZERA_BIN="${1:-./zera-bin-f5}"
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

echo "=== OZET: PASS=$PASS FAIL=$FAIL ==="
[[ "$FAIL" -eq 0 ]]
