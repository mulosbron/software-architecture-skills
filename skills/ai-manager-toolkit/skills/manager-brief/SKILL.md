---
name: manager-brief
description: Belirsiz veya dağınık görevleri 4 parçalı yönetici komutuna (Hedef, Amaç/Neden, Sakin Sınırlar, Bitti Tanımı) dönüştürür. Kullanıcı "komutu netleştir", "görevi yapılandır", "prompt yaz" veya karmaşık bir iş devri istediğinde kullan.
---

# Yönetici Gibi İş Ver (4 Parçalı Brief)

## Amaç
Uygulama adımlarını mikro-yönetmeden, ajanın kendi başına doğru küçük kararlar alabileceği net, sakin ve doğrulanabilir bir görev tanımı oluşturmak.

## Çalışma Adımları

1. **Eksik Parçaları Tespit Et**
   Kullanıcının isteğini şu 4 eksende kontrol et:
   - **Parça 1 — Tam Hedef (Ne?):** İstenen nihai çıktı net mi? (Nasıl yapılacağına karışma; planı ve hedefi belirle, ara adımları modele bırak.)
   - **Parça 2 — Amaç (Neden?):** Bu işin neden istendiği belli mi? (Model uzun görevlerde onlarca küçük karar verir; amacı bilirse kullanıcı gibi karar verir.)
   - **Parça 3 — Sakin Sınırlar (1–2 Kritik Kural):** Dokunulmaması gereken dosyalar, yasaklı aksiyonlar veya kısıtlar var mı?
     - *Dil Kuralı:* BÜYÜK HARF, "KESİNLİKLE", "ÇOK ÖNEMLİ", "ASLA" gibi bağıran ifadeler kullanma. Sakin bir dille ve sebebini ekleyerek yaz (sert ifadeler yeni modellerde aşırı tepkiye yol açabilir).
   - **Parça 4 — Bitti Tanımı (Doğrulama Kriteri):** Ajan işin bittiğini kendi kendine nasıl kontrol edecek? (Örn. her tespitin altında birebir alıntı olması, tüm testlerin geçmesi, belirli bir şemaya uyması.)

2. **Netleştirme Turu (Gerekirse)**
   Eğer 4 parçadan herhangi biri eksikse, tahmin etmek yerine kullanıcıya **sırayla** en fazla 3 kısa soru sor.

3. **4 Parçalı Brief Çıktısı Üret**
   Tüm parçalar netleştiğinde aşağıdaki şablonla tek ve kullanıma hazır bir görev komutu üret:

```markdown
## Görev Briefi
- **Hedef:** <Nihai çıktı ve kapsam>
- **Amaç (Neden):** <Bu çıktının hangi karar veya problem için kullanılacağı>
- **Sınırlar:**
  - <Sınır 1> — *Sebep:* <Gerekçe>
  - <Sınır 2> — *Sebep:* <Gerekçe>
- **Bitti Tanımı (Öz-Kontrol):**
  - <Ajanın durmadan önce doğrulayacağı somut koşul>
```

4. **Otomatik Kontrol**
   Mümkünse oluşturulan komutu `scripts/lint_prompt.sh` ile kontrol ederek bağıran ifade veya eksik bitti tanımı kalmadığını doğrula.
