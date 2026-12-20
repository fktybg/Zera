<p align="center">
  <img src="assets/zera-logo.svg" width="96" alt="Zera Logo">
</p>

<h1 align="center">Zera</h1>

<p align="center">
  Sıfır dış bağımlılıkla doğrudan Linux x86-64 ELF64 üreten, kendi kendini derleyen (self-hosted) sistem programlama dili.
</p>

---

Zera, `.zr` kaynak dosyalarını C derleyicisi, Python veya harici bir assembler gerektirmeden doğrudan çalıştırılabilir **ELF64 (`ET_EXEC`)** ikililerine dönüştürür. Dilin çekirdeği; ham bit genişlikleri, açık bellek/işaretçi kontrolü, Türkçe anahtar kelimeler ve modüler erişim denetimi (`umumi`/`mahrem`) üzerine kuruludur.

## Öne Çıkan Özellikler

- **Self-Hosted Derleyici:** `lexer`, `parser`, Linear Scan `IR`, x86-64 kodlayıcı (`enc`) ve ELF64 üretici (`elf`) tamamen Zera ile yazılmıştır.
- **Doğrudan ELF64 Çıktısı:** 3 `PT_LOAD` segmentli (`R-X` kod `0x400000`, `R--` salt-okunur `.rodata`, `RW-` veri), `0x1000` sayfa hizalı, section table içermeyen kompakt ikililer.
- **Linear Scan IR ve Optimizasyonlar:** Sabit katlama, kuvvet indirgeme, kopya yayılımı, yerel CSE, SIB adres katlama, bellek-ALU birleştirme, LICM, DCE ve döngü derinliği ağırlıklı yazmaç tahsisi (`v_weight`).
- **Ham Bit Türleri ve Açık İşaretçiler:** `b8`, `b16`, `b32`, `b64` (wrap-around, literal min-fit); işaretçiler ham `b64` + `*bN`/`*Yapi` yorum katmanıdır. Eleman erişimi `p[i]`, bayt kaydırma `be(p, n)` / `bc(p, n)` ve bayt farkı `p - q` üzerinden yapılır (`p+n`/`p-n` yoktur).
- **Çoklu Dönüş (`RAX`/`RDX`):** Fonksiyonlar `(T1, T2)` döndürebilir; `_` ile kullanılmayan değerler atlanabilir.
- **Saf CTFE ve `.rodata`:** Tek satırlık sabit ifadeler derleme anında katlanır; sabit diziler, metinler ve tekilleştirilmiş string literalleri salt-okunur `.rodata` segmentinde tutulur.
- **Katı Modül Sistemi:** `ekle [ad =] "kok/yol"` ile kök veya yerel dizinden modül yükleme (`modul.sembol`). Ön eksiz veya geçişli erişim yoktur; 5 sembol türünde `umumi`/`mahrem` bildirimi zorunludur.
- **Sistem Çağrısı ve Yerleşikler:** `adres`, `boyut`, `hiza`, `be`, `bc`, `sistem(no, a1..a6)` ve bellek yönetimi için `yeni` / `birak` (GC bir dil semantiği değil, çalışma zamanı modu seçeneğidir).

## Hızlı Örnek

```zera
ekle "core/io"

fonk (b64, b64) topla_ve_carp(a: b64, b: b64)
    dondur a + b, a * b
son

fonk b32 ana()
    mesaj = "Merhaba, Zera!\n"
    io.yaz(1, mesaj, mesaj.uzunluk)

    toplam: b64, carpim: b64 = topla_ve_carp(6, 7)
    eger toplam == 13 ve carpim == 42
        dondur 0
    son
    dondur 1
son
```

Derleme ve çalıştırma:

```sh
./zera-bin merhaba.zr -o merhaba
./merhaba
```

Kendi kendini derleme (bootstrap) doğrulaması:

```sh
./zera-bin compiler/zera.zr -o /tmp/zera-s2
/tmp/zera-s2 compiler/zera.zr -o /tmp/zera-s3
cmp /tmp/zera-s2 /tmp/zera-s3
```

## Derleyici Seçenekleri

```text
zera-bin [-d|-k|-dg] [-O0|-O1|-ir|-eski] [+b] [-kok <dizin>] <kaynak.zr> [-o <cikti>]
```

| Seçenek | Açıklama |
| :--- | :--- |
| `-O1` / `-ir` | Linear Scan IR ve optimizasyon geçişleri (varsayılan). |
| `-O0` | Optimizasyonsuz IR kod üretimi. |
| `-eski` | Önceki stack-machine kod üreticisi. |
| `-d` | Varsayılan mod (`.rodata` yazma koruması derleme zamanında açık). |
| `-k` / `-dg` | Alternatif çalışma zamanı modları (derleme zamanı yazma engeli kapalı, `PF_R` segment kilidi her modda etkin). |
| `+b` | Doğrudan ELF64 çıktısı. |
| `-kok <dizin>` | Modül arama kök dizinini belirtir. |
| `-o <cikti>` | Üretilen çalıştırılabilir dosyanın yolu. |

## Dil Özeti

- **Giriş ve Akış:** `fonk b32 ana() ... son`, `dondur` (her zaman fonksiyon dönüşü), `eger ... yoksa ... son`, `dongu ... kir/devam ... son`.
- **Bit İşleçleri:** `@` (VE), `\` (VEYA), `#` (XOR), `~` (DEĞİL), `//` (sola kaydır), `\\` (`u()` ile mantıksal, `i()` ile aritmetik sağa kaydır).
- **Yapılar ve Sabitler:** `yapi`, `kume`, `sabit`, fonksiyon işaretçileri (`*fonk`), `unsafe` (rezerve).

## Proje Yapısı

```text
zera/
├── compiler/        # Self-hosted derleyici (lexer, parser, ir, enc, elf, codegen, zera)
├── core/            # Standart kütüphane modülleri
│   ├── io.zr        # ac, oku, yaz, kapat, uzunluk_sifira, yol_sifirli
│   ├── string.zr    # Metin karşılaştırma ve yardımcılar
│   ├── memory.zr    # kop, dlr, sfa, karsi
│   └── kuant.zr     # Kuant v1 blok kuantizasyon çözücü ve paketleyici
├── tests/           # Regresyon, codegen, ELF, lexer, parser, kuant ve bayt testleri
├── scripts/         # Kurulum ve yardımcı betikler
├── assets/          # Logo ve dosya ikonu (zera-logo.svg, text-x-zera.svg)
├── test_hepsi.sh    # Otomatik test koşucusu
└── ZERA.md          # Geliştirme günlüğü, kilitli kararlar ve derleyici notları
```

## Doğrulama ve Ölçümler

- **Bootstrap Sabit Nokta:** Linear Scan IR arka ucu kendi kendini birebir aynı ikiliyle derler (`s2 == s3`).
- **Test Paketi:** `./test_hepsi.sh` -> **62/62 PASS** (`-O1`, `-O0`, `-eski`, `-k` modlarında doğrulandı).
- **Bayt Düzeyi Kodlayıcı Testi:** `compiler/enc.zr` içindeki 2024 x86-64 kodlama komutu GNU `as` / `objdump` ile karşılaştırıldı; anlamsal hata **0** (`enc_ldg` 16-bit sıfır uzatma dahil düzeltildi).
- **ELF64 Yerleşim Denetimi:** 3 `PT_LOAD` segmenti sayfa hizalı, çakışmasız, salt-okunur `.rodata` kilitli ve dosya sonunda artık bayt **0 B**.

**Önceki baz ölçümler** (`i5-14600K`, IR öncesi `zera-bin-f7 -k` vs `gcc`):

| Test | Zera (`f7 -k`) | C (`-O0`) | C (`-O2`) | C (`-O3`) |
| :--- | ---: | ---: | ---: | ---: |
| Boş başlatma (süre / boyut) | **0.08 ms / 4112 B** | — | 0.23 ms / 16216 B | — |
| Ray-Sphere Q16.16 (524K ışın) | 112.68 ms | 107.04 ms | 71.12 ms | 69.21 ms |
| AI `b8 -> b32` (134M MAC)* | 316.86 ms | 124.36 ms | 11.64 ms | 10.81 ms |
| AI `b32 -> b32`* | 311.40 ms | 128.44 ms | 18.52 ms | 18.78 ms |

<sub>*AI baz ölçümleri zayıf `mod256=0` sağlamasıyla alınmıştır; Linear Scan IR ve `xor`/`shift` sağlamasıyla yeniden ölçülecektir.</sub>

## Yol Haritası

- **Tamamlananlar:** Çekirdek kütüphaneler (`io`, `string`, `memory`), `core/kuant.zr` v1, self-hosted derleyici, modül ve `umumi`/`mahrem` denetimi, `RAX`/`RDX` çoklu dönüş, saf CTFE + `.rodata`, Linear Scan IR ve döngü ağırlıklı spill.
- **Sıradaki Adımlar:**
  - Yaprak fonksiyonlarda `pool_b` yazmaç havuzunu genişletme ve `CALL` argüman temizliği.
  - Hazır komut seçimi eklemeleri (`imul` 3-operand, `lea` 3-adres, `enc_alu_rm_sib`, `enc_str_sib_i`, `enc_cmovcc_rr`, `IR_UDIV`/`IR_UMOD` kuvvet indirgeme).
  - Küçük yaprak fonksiyonlar için güvenli `inline` açılımı.
  - IEEE-754 kayan nokta (`k32`/`k64`) ve düşük bit AI / SIMD (`SSE2`/`AVX2`) desteği.

## Lisans

Bu proje **MIT Lisansı** altında sunulmaktadır. Ayrıntılar için `LICENSE` dosyasına bakabilirsin.
