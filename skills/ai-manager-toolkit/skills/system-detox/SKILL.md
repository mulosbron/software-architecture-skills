---
name: system-detox
description: İki haftada bir (veya 6 aylık temiz sayfa kontrolünde) AGENTS.md/CLAUDE.md, skiller, hooklar ve zamanlı görevlerdeki şişmeyi, çakışan kuralları ve bozuk/kullanılmayan öğeleri tarar; tek sayfalık temizlik planı sunar.
---

# Sistem Budama ve Detox (2 Haftalık Bakım)

## Amaç
Zamanla yüzlerce satırdan binlerce satıra şişen kural dosyalarının, çakışan talimatların, kopya öğelerin ve sessizce hata veren arka plan görevlerinin ajanı yavaşlatmasını ve kullanım limitini eritmesini önlemek.

## Çalışma Adımları

1. **Otomatik Tarama Çalıştır**
   Proje kökünde `scripts/audit_agent_bloat.sh` betiğini çalıştır ve üretilen raporu oku.

2. **5 Temel Sağlık Kontrolü**
   - **Şişme Kontrolü:** `AGENTS.md` / `CLAUDE.md` 150 satırı geçmiş mi? (Geçmişse gereksiz veya yeni modellerin zaten kendiliğinden yaptığı kuralları işaretle.)
   - **Üslup Kontrolü:** Bağıran (BÜYÜK HARF, "KESİNLİKLE", "ASLA") kural satırları var mı? Sakin ve gerekçeli dile çevir.
   - **Çakışma Kontrolü:** Birbiriyle çelişen talimatlar veya iki farklı skilde tekrar eden kurallar var mı?
   - **Ölü / Kopya Öğeler:** Son 30 günde hiç kullanılmamış skiller, kopya kurallar veya eski proje kalıntıları.
   - **Sessiz Hata Veren Görevler:** Hata logu üreten veya artık geçersiz dosya/URL'ye bakan zamanlı görevler ve hooklar.

3. **Tek Sayfalık Temizlik Planı Sun**
   Hiçbir dosyayı kullanıcı onayı olmadan silme. Aşağıdaki tabloyla tek sayfalık öneri sun:

| Öğe / Dosya | Sorun Tipi | Önerilen Aksiyon | Tahmini Token Kazancı |
| :--- | :--- | :--- | :--- |
| ... | Şişme / Çakışma / Kullanılmıyor / Bozuk | Sil / Birleştir / Sadeleştir | ~X token/sohbet |

4. **Onay Sonrası Temizlik**
   Kullanıcı onayladığında önce yedek al (`scripts/six_month_reset.sh --backup-only`), sonra onaylanan temizliği uygula ve yeni satır/token özetini paylaş.
