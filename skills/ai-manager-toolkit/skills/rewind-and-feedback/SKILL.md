---
name: rewind-and-feedback
description: Ajan hatalı çıktı ürettiğinde sohbeti kirletmeden başa sarma, kök neden sorgulama, 3 parçalı geri bildirim verme ve model değiştirirken prompt cache kaybını önleyen devir teslim (HANDOFF.md) oluşturma akışı.
---

# Hata Çıkınca Kavga Etme, Başa Sar

## Ne Zaman Kullanılır?
- İlk çıktı beklentiden saptığında veya tonu/formatı yanlış geldiğinde.
- Sohbette 2+ tur düzeltme yapıldıysa ve bağlam kirlenmeye başladıysa.
- Daha güçlü bir modele geçmeden önce cache sıfırlanmasını ve yüksek token tüketimini önlemek gerektiğinde.

## 4 Adımlı Kurtarma Protokolü

### 1. Kök Neden Sorgusu (Amanda Askell Yöntemi)
Düzeltmeye geçmeden önce sapmanın kaynağını anla:
- Ajana doğrudan sor: *"Bunu neden bu şekilde yaptın? Hangi varsayıma veya eksik bilgiye dayandın?"*
- Gelen cevaptan ilk komutta eksik kalan bağlamı (teslim tarihi, örnek üslup, sınır, kontrol cümlesi) çıkar.

### 2. Başa Sarma mı, Sohbet İçi Düzeltme mi?
- **Başa Sar (Tercih Edilen):** Çıktı kökten saptıysa sohbeti kirletme.
  - Web/Masaüstü arayüzünde: İlk mesajdaki **Düzenle (Edit)** butonunu kullan; eksik bağlamı, 2 örnek referansı ve bitti tanımını ekleyip temiz çalıştır.
  - CLI / Kod ajanında: Çift `Esc` veya `/rewind` ile geri sar.
- **Sohbet İçi 3 Parçalı Geri Bildirim (Küçük Sapmalarda):** Tek mesajda mutlaka şu 3 öğeyi birlikte ver:
  1. **Ne yanlış:** Somut hatalı bölüm.
  2. **Neden yanlış:** Hedefle veya sınırla nasıl çeliştiği.
  3. **Doğrusu neye benziyor:** Beklenen yapı, ton veya kısa örnek.
  - Tek çıktı yerine **2–3 alternatif** iste ve en iyisi üzerinden devam et.

### 3. Düşünme Seviyesi ve Model Değişimi Kuralı
- Çıktı hâlâ yetersizse önce mevcut modelin düşünme (reasoning/effort) seviyesini artır (örn. ortadan yükseğe).
- Daha güçlü bir modele geçmek şartsa **aynı sohbetin ortasında model değiştirme** (kısa süreli ön bellek / cache sıfırlanır, tüm konuşma baştan okunur ve limit/fatura katlanır).

### 4. Temiz Devir Teslim (`HANDOFF.md`)
Yeni sohbete geçmeden önce mevcut modele kısa bir `HANDOFF.md` yazdır (veya `scripts/create_handoff.sh` çalıştır):
- Mevcut hedef ve amaç
- Alınan kesin kararlar
- Denenip elenen yaklaşımlar (tekrar edilmemesi için)
- Mevcut dosya durumu ve bir sonraki somut adım
