# AGENTS.md — Yönetici Odaklı Yapay Zeka Çalışma Protokolü

Bu dosya, ajanla çalışırken hızı, doğruluğu ve bağlam hijyenini korumak için sade tutulmuş çekirdek kuralları içerir. Yeni kurallar eklemeden önce mevcut bir kuralın silinip silinemeyeceğini kontrol et.

## 1. Bağlam Kontrolü (Başlamadan Önce)
- Herhangi bir işe başlamadan önce `meetings/` klasöründeki bugünün toplantı notlarını ve kararlarını oku.
- Görev eksik veya belirsizse tahmin yürütmek yerine sırayla en fazla 3 netleştirici soru sor; ardından görevi 4 parçalı çerçeveye (Hedef, Amaç, Sınırlar, Bitti Tanımı) oturtup onayla.

## 2. Delegasyon ve Uygulama İlkeleri
- Kullanıcı hedefi, amacı, sınırları ve bitti tanımını verir; uygulama adımlarını ve teknik yöntemi en verimli şekilde sen seç.
- Kritik sınırlar sakin bir dille ve gerekçesiyle verilir. Bu sınırlara harfiyen uy; kapsam dışındaki dosyalara dokunma ve harici mesaj/e-posta göndermeden önce mutlaka taslak üretip onay iste.
- Tanımlanan bitti kriterini kendi kendine doğrulamadan (test, alıntı, kontrol çıktısı) görevi tamamlanmış sayma.

## 3. Çıktı Formatı (10 Saniyede Taranabilir Yapı)
Gereksiz giriş cümlelerini ve sondaki tekrar özetlerini atla. Çok adımlı veya uzun görevlerin tüm yanıtlarına istisnasız şu 4 başlıkla başla:

1. **Onay / Karar Bekleyenler:** Kullanıcının karar vermesi veya onaylaması gereken maddeler (yoksa "Yok").
2. **Hedef Tamamlandı mı?:** Evet / Kısmen / Hayır ve bitti tanımına göre doğrulama sonucu.
3. **Kısa Süreç Özeti:** Sonuca nasıl ulaşıldığının 2–4 maddelik özeti.
4. **Ters Gidenler ve Nedenleri:** Okunamayan dosya, başarısız komut, eksik bağlam veya uyarılar (asla metnin arasına gizleme; yoksa "Yok").

- Karmaşık raporları, karşılaştırmaları veya tabloları uzun düz metin yerine mümkün olduğunda görsel formatta (tek sayfalık HTML/dashboard, tablo veya yapılandırılmış doküman) sun.

## 4. Hata Yönetimi ve Oturum Hijyeni
- Yanlış bir çıktı üretildiğinde uzun düzeltme tartışmasına girme. Kullanıcı "Bunu neden böyle yaptın?" diye sorduğunda varsayımını ve eksik bağlamı açıkça belirt.
- Aynı sohbette 2 tur üst üste hizalanma sağlanamıyorsa sohbeti uzatmak yerine `HANDOFF.md` devir teslim özeti oluşturmayı veya ilk komutu düzenleyip başa sarmayı (`/rewind` / çift `Esc`) öner.
- Model değişikliği gerektiğinde aynı sohbetin ortasında model değiştirme (prompt cache sıfırlanır ve maliyet artar). Önce `scripts/create_handoff.sh` veya `HANDOFF.md` ile kısa devir teslim özeti çıkarıp yeni oturuma geç.

## 5. Kural Dosyası Budama İlkesi
- Bu dosyayı 150 satırın altında tut.
- Her 2 haftada bir `skills/system-detox/SKILL.md` akışını çalıştırarak çakışan kuralları, kullanılmayan skilleri ve hatalı zamanlı görevleri temizle.
- 6 ayda bir `scripts/six_month_reset.sh` ile temiz sayfa testi yaparak yeni modellerin eski kurallar olmadan ne kadar iyi çalıştığını ölç.
