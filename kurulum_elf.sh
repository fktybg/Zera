#!/usr/bin/env bash
set -e

mkdir -p compiler

# Bu betik, indirilen compiler/enc.zr, compiler/elf.zr ve test_elf.zr dosyalarini
# derleyip ilk calisan bagimsiz ELF64 ciktisini (/tmp/zera_ilk_elf) calistirir.
python3 zera.py +b -k test_elf.zr -o test_elf
./test_elf
echo "test_elf (uretim) exit=$?"

echo "--- Ilk uretilen ELF64 ikilisi (/tmp/zera_ilk_elf) calistiriliyor ---"
set +e
/tmp/zera_ilk_elf
kod=$?
set -e
echo "/tmp/zera_ilk_elf exit=$kod"

if [ "$kod" -eq 42 ]; then
    echo "BASARILI: Zera kendi urettigi ELF64 ikilisini calistirdi (exit=42)!"
    sed -i 's/compiler\/lexer.zr tamam;/compiler\/lexer.zr, compiler\/enc.zr, compiler\/elf.zr tamam;/' ZERA.md
    cat >> ZERA.md << 'EOF'
- [FAZ-4] compiler/enc.zr + compiler/elf.zr tamam; ilk standalone ELF64 (/tmp/zera_ilk_elf) uretildi ve exit=42 ile calisti
EOF
fi
