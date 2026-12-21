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
- Hedef: Faz 4 + Kuant v1 + Faz 5/1 RAX/RDX + Faz 5/2a saf CTFE/.rodata TAMAM (zera-bin-f7, PASS=62); Linear Scan IR (-ir/-O1 varsayılan, -O0/-eski seçenekli) çalışma dizininde commit edilmemiş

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
- [FAZ-4/KUANT] core/kuant.zr + test_kuant.zr eklendi (zera-bin-f5 ile Kuant v1 OK!, exit=0): BTablo (16B, B8_U/B16_U/B32_U/B64_U), GrupTanim (32B), 12B aykırı çifti, ham kip, kayıplı kip, negatif taban, 1/2/4B işaretli artık, tek sayılı grup dolgu ve sınır red testleri geçti
- [BIT-KAYDIR] Mevcut // (shl) ve \\ (u()->shr, i()->sar) dogrulandi (test_kaydir=0); <</>> takma adi eklenmeyecek. core/kuant.zr bolmeleri ve artik_isaretli_oku // ve \\ ile sadelestirildi; test_hepsi.sh PASS=31 FAIL=0
- [TEMIZLIK] test_kaydir kalici olarak test_hepsi.sh icine eklendi (PASS=32 FAIL=0); MIT LICENSE dogrulandi/eklendi
- [FAZ-4/KUANT] grup_kodla + KodTampon + 256->32 veri_paketle eklendi (is_mi param, 2 adimli inlier taban, 12K vs N*delta, isaretsiz kayipsiz HAM geri donus, en yakin giris); test_kuant.zr round-trip/sinir testleri ve test_hepsi.sh PASS=32 FAIL=0
- [FAZ-5/RAX-RDX] fonk (T1, T2) / dondur e1, e2 / v, e = f(...) + v: T1, e: T2 = f(...) + '_' atlama eklendi; sessiz hata yutma engeli ve dis modul ret_yapi/ret2_yapi mahrem sizinti denetimi kapatildi; zera-bin-f6 self-host sabit nokta (127167B), test_hepsi.sh PASS=46 FAIL=0
- [FAZ-5/CTFE-RODATA] elf.zr: 3. PT_LOAD segmenti (PF_R .rodata, yerlesim_hesapla_ro/elf_olustur_ro; eski imzalar korundu); parser.zr/codegen.zr: tek satirlik CTFE ifade katlama (ileri/capraz referans, dongu/sifir-bolme engeli), sabit dizi/metin ve tekillestirilmis string literalleri .rodata icinde (FIX_RODATA), global ilk deger CTFE yamama; Secenek 3: PF_R her modda kilitli, derleme zamani yazma engeli -d acikken (-k/-dg kapali); zera-bin-f7 self-host sabit nokta (143376B, f7-b == f7-c), test_hepsi.sh PASS=62 FAIL=0
- [BENCH-BAZ] i5-14600K (zera-bin-f7 -k vs gcc): bos baslatma Zera 0.08ms/4112B vs C 0.23ms/16216B; Ray-Sphere Q16.16 (524K isin, rc=187) Zera 112.68ms vs C -O0 107.04ms / -O2 71.12ms / -O3 69.21ms; AI b8->b32 (256x256x8, 134M MAC) Zera 316.86ms vs C -O0 124.36ms / -O2 11.64ms / -O3 10.81ms / nat 11.39ms; AI b32->b32 Zera 311.40ms vs C -O0 128.44ms / -O2 18.52ms / -O3 18.78ms / nat 6.62ms (not: AI mod256=0 zayif saglama, IR sonrasi xor/shift saglamasiyla olculecek)
- [AI-KARAR] Dusuk bit asamali: (1) INT8/artik kuantizasyon + b8->b32 nokta carpimi, (2) INT4 paketli depolama (SIMD yazmacinda INT8'e acip b32 biriktirme) + FP16/BF16 donusum. SIMD yolu: SSE2 taban (loop unroll, reg biriktirme, hizalama, cache tiling, scheduling) + CPUID ile AVX2 hizli alternatif. No-alias: ilk surumde -d modunda kontrol, -k modunda varsayim (sozdizimi acik). Matris operasyonu: '@' bit VE olarak kilitli; adaylar core/tensor.zr API (onerilen) veya ayri '@@' islec (acik). GEMM teknikleri: mikro-cekirdek (4x8/6x16), L1/L2/L3 tiling, panel paketleme, fused bias+ReLU/SiLU+kuant epilogue, 64B hizalama+prefetch, clone/futex cok cekirdek

## Sıralı yol haritası (19 Ara 2026)
### Tamamlanan
1. Faz 1: core/io.zr, core/string.zr, core/memory.zr
2. Faz 3A-3D: zera.py v0.4-v0.7 (+b ELF64, be/bc, p-q, // \\ ; @ \ #, kisa devre)
3. Faz 4: self-host zera-bin-f5 (118264B, Python'suz sabit nokta)
4. Faz 4: kok-goreli ekle [ad =] "yol", -kok, 5 turde umumi/mahrem, kapsamli sabit sizinti engeli
5. core/kuant.zr v1 cozucu + test_kuant.zr (heap'siz, 16B BTablo B8_U-B64_U, 32B GrupTanim, 12B aykiri, HAM/kayipli)
6. // ve \\ dogrulamasi + core/kuant.zr sadelestirmesi

### Yapılacaklar (sıralı)
1. [TAMAM] Kisa temizlik: test_kaydir test_hepsi.sh icine eklendi (PASS=32 FAIL=0), MIT LICENSE ve ZERA.md kaydedildi
2. [TAMAM] core/kuant.zr v1 paketleyici (KodTampon, grup_kodla, 256->32 veri_paketle) ve round-trip testleri (test_hepsi.sh PASS=32 FAIL=0)
3. Kuant v1.5/v2 (opsiyonel): ayri tablo_kur, ZERA sihirli baytli dosya kabi, gerekirse artik_taban veya FP16/BF16 kayipli kip
4. Faz 5 (her adimda test_hepsi.sh): [TAMAM] RAX/RDX coklu donus + hata temsili (zera-bin-f6, PASS=46) -> saf CTFE + .rodata -> Linear Scan IR -> IEEE-754 k32/k64 + AI dusuk bit -> kalan C kararlari (struct-by-value, widen, volatile/atomik/inline-asm)
5. Faz 6 (AI/GEMM): i-k-j + fused Kuant matvec olcumu -> enc.zr SIMD (SSE2/AVX2) -> hibrit satir+bloklama + cok cekirdek (clone/futex) -> gerekirse disk streaming icin cift tamponlu asenkron I/O

### Sıradaki IR iyileştirmeleri
- Döngü ağırlıklı spill seçimi (ir_regalloc) — En yüksek getiri, en düşük risk. Şu anki "en uzun end" kuralı yüzünden döngü dışında tanımlı ama döngü içinde sürekli okunan değerler en sıcak noktada spill olabiliyor. opt_licm zaten döngü aralıklarını (IrLoop) buluyor; her vreg için agirlik += 1 << (min(derinlik, 3) * 4) tutup end yerine en düşük ağırlıklı aralığı spill etmek doğrudan Zera'nın ürettiği her döngüyü iyileştirir.
- Küçük/yaprak fonksiyonlarda pool_b genişletme + CALL argüman temizliği — Zera'nın 9 yazmaçlık havuzunu çağrısız fonksiyonlarda RAX/RCX/RDX dahil 11–12 yazmaca çıkarır, push/pop maliyetini sıfırlar ve register baskısını paketlemeye gerek kalmadan kaynağında azaltır.
- Küçük komut seçimi (IR_MULI 3-operand imul, IR_ADD 3-adresli lea, IR_UDIV/IR_UMOD kuvvet indirgeme, test r, r).
- İki seviyeli inline / inline_yok + otomatik küçük yaprak inline — IR tarafında özyinelemesiz, küçük yaprak fonksiyonlar için güvenli açma + parser'a inline belirteci ekleme.
- SWAR / paketleme deneyi (opsiyonel ileri aşama) — Normal regalloc + döngü ağırlıklı spill oturduktan sonra yalnızca uniform bit işlemleri (v[i] ^= m) için desen eşleştirmesi olarak eklenebilir.
