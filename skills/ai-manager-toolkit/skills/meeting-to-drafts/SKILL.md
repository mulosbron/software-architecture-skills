---
name: meeting-to-drafts
description: Bugünün toplantı notlarını okur, çıkan kararları bağlama dahil eder, ajan tarafından yapılabilecek görevleri ayıklar ve hiçbir şeyi dışarı göndermeden onay bekleyen hazır taslaklar üretir.
---

# Toplantı Kararlarından Hazır Taslak Üretici

## Amaç
Kararların kapalı sohbetlerde veya toplantılarda kalmasını önlemek. Toplantıdan 10 dakika sonra kullanıcıya sadece bir "yapılacaklar listesi" değil, **onaylayıp geçebileceği hazır taslaklar** sunmak.

## Çalışma Adımları

1. **Bugünün Notlarını Tara**
   `meetings/` klasöründeki bugünün tarihini taşıyan toplantı notlarını (veya `scripts/meeting_inbox_scan.sh` çıktısını) oku.

2. **Görevleri Sınıflandır**
   Toplantıdan çıkan her eylem maddesini 3 kovaya ayır:
   - **Ajan Taslaklayabilir:** E-posta yanıtı, özet doküman, kod değişikliği PR taslağı, araştırma raporu, takip mesajı, görev kartı.
   - **İnsan Kararı Gerekli:** Stratejik onay, bütçe, hassas iletişim.
   - **Bilgi / Bağlam Kararı:** Gelecek işlerde uyulacak yeni karar (kalıcı bağlama not düşülecek).

3. **Taslakları Hazırla (Gönderme!)**
   "Ajan Taslaklayabilir" kovasındaki her iş için somut taslağı üret (`drafts/YYYY-MM-DD/` altına kaydet veya onay formatında sun).
   - **Kesin Sınır:** Kullanıcı açıkça onaylamadan hiçbir e-posta gönderme, mesaj atma veya canlı sistemi değiştirme.

4. **4 Başlıklı Yönetici Özetiyle Sun**
   Çıktının en başına onay bekleyen taslakların listesini koy; kullanıcı sadece "1 ve 3'ü gönder, 2'yi şu şekilde güncelle" diyebilsin.
