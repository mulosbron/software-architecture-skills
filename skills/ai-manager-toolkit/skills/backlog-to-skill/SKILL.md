---
name: backlog-to-skill
description: '"Hiç Vakit Bulamadıklarım" listesindeki ertelenmiş işleri analiz eder, haftalık/aylık en yüksek kaldıraçlı işi seçer ve onu tekrar kullanılabilir bir SKILL.md dosyasına veya zamanlı göreve dönüştürür.'
---

# Ertelenmiş İşleri Skille / Otomasyona Çevir

## Amaç
Yapay zeka öncesinde "vaktim yok" diye rafa kaldırılan işleri (eski müşteri takibi, destek kayıtlarından tıkanıklık analizi, yeni içerik/pazarlama kanalı, uzun videodan kısa video şablonu vb.) sistematik biçimde çalışan bir skille veya zamanlı göreve dönüştürmek.

## Çalışma Adımları

1. **Backlog Listesini Oku**
   `templates/backlog.md` (veya projenin kökündeki `backlog.md`) dosyasını oku. Liste yoksa kullanıcıdan son 1 ayda "vaktim yok" diye ertelediği 3–5 işi iste.

2. **Kaldıraç Skorlaması Yap**
   Her maddeyi 3 kritere göre (1–5) değerlendir:
   - **Tekrar Sıklığı:** Haftada/ayda kaç kez yapılabilir?
   - **Otomasyon Uygunluğu:** Ajanın mevcut araçlarıyla (dosya, web, takvim, e-posta taslağı) uçtan uca yapılabilir mi?
   - **İş Etkisi:** Gelir, zaman tasarrufu veya kaliteye katkısı ne kadar?

3. **Tek Aday Öner ve Dönüştür**
   En yüksek skorlu **1** maddeyi seç ve şu iki formattan hangisine daha uygun olduğunu belirt:
   - **Tek Tuşluk Şablon (`SKILL.md`):** Tetiklenince çalışan tekrarlı iş akışı.
   - **Zamanlı Görev (Cron / Scheduled Task):** Belirli periyotlarla arka planda çalışıp taslak hazırlayan görev.

4. **İskeleti Oluştur**
   Kullanıcı onayladığında `scripts/backlog_picker.sh --scaffold <skill-adi>` ile klasör iskeletini aç, `SKILL.md` içeriğini 4 parçalı yönetici standardında doldur ve `backlog.md` dosyasındaki durumunu güncelle.
