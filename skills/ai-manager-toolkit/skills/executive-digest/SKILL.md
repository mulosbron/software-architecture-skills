---
name: executive-digest
description: Uzun ajan çıktılarını 10 saniyede taranabilir 4 başlıklı yönetici özetine ve görsel formatlara (HTML dashboard, tablo, yapılandırılmış doküman) dönüştürür.
---

# 10 Saniyede Taranabilir Yönetici Çıktısı

## Amaç
İnsan inceleme darboğazını ortadan kaldırmak. Gereksiz girişleri, tekrar özetlerini ve metin arasına gömülmüş hataları temizleyip karar vericiye anında aksiyon alınabilir çıktı sunmak.

## Zorunlu Üst Blok (Her Cevabın En Başında)

Her yanıtı istisnasız şu 4 blokla aç:

```markdown
### 1. Onay / Karar Bekleyenler
- [Varsa karar/onay maddeleri; yoksa "Yok."]

### 2. Hedef Gerçekten Bitti mi?
- **Durum:** Evet / Kısmen / Hayır
- **Doğrulama:** [Bitti tanımına göre yapılan kontrol]

### 3. Bu Sonuca Nasıl Gelindi? (Kısa Özet)
- [En fazla 3–4 kısa madde]

### 4. Ters Giden Bir Şey Oldu mu ve Neden?
- [Okunamayan kaynak, atlanan adım, hata veya risk; yoksa "Yok."]
```

## Görsel Format Yönlendirme Kuralı
Uzun düz metin yerine içerik tipine göre en hızlı taranan formatı öner veya üret:
- **Çoklu seçenek / metrik / rapor** → Tek sayfalık görsel HTML rapor veya dashboard.
- **Sayısal veri / karşılaştırma listesi** → Tablo / CSV / E-tablo.
- **Beyin fırtınası / akış** → Diyagram / görsel şema.
- **Müşteri veya ekip paylaşımı** → Yapılandırılmış kısa doküman veya sunum.
