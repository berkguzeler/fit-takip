# Fit Takip V2

1. Supabase veritabanınızın yedeğini alın. SQL Editor > New query ekranında upgrade.sql içeriğini çalıştırın. Başarısız olursa hata metnini kontrol edin; migration transaction kullanır. Mevcut tabloları veya kayıtları silmez. Mevcut tabloların ID varsayılanları, kolon tipleri ve RLS politikaları kaynak kodundan tam doğrulanamadı.
2. GitHub'daki mevcut fit-takip deposuna ZIP içeriğini (klasörün kendisini değil) yükleyin ve commit edin. Mevcut Vercel projesi otomatik yayınlayabilir. VITE_SUPABASE_URL ve VITE_SUPABASE_ANON_KEY mevcut ayarlarda kalmalı. Yalnızca anon/publishable anahtar kullanın.
3. Yerel test için npm install, .env.example dosyasını .env.local olarak kopyalayın, kendi değerlerinizi girin, npm run dev. npm run build ile üretim derlemesi yapın.
4. Giriş, hedef kaydetme, besin kaydetme, plan hesaplama, ağırlık/tekrar/RIR, geçmiş analiz ve tema değişimini deneyin.

## Notlar
- 90 besin ve 154 hareket için ekleme tanımları. Besin değerleri yaklaşık, 100 gram içindir. Paket etiketini esas alın. SQL aynı isimli besin/hareketi yeniden eklemez. Bazı eski adlandırmalar farklı olabilir.
- Katch-McArdle formülü Ağırsağlam sayfasındaki temel yöntemdir; aktivite/kalori farkları düzenlenebilir standart katsayılardır, site ile birebir aynı özel algoritma değildir.
- Günlük / son 7 / son 30 gün analizi. Hedef geçmişi yoktur; güncel hedef eski günlerde de kullanılır. Eksik günler ortalamaya dahil edilmez. Hacim = set × tekrar × kg; kas grubu ana kas üzerinden belirlenir. Kardiyo için ayrı süre/mesafe takibi yoktur.
- Plan çözücü negatif gram üretmez; mümkün olmayan makrolarda uyarır. Özel besin/movement ekleme mevcut veritabanı yönetimi üzerinden yapılır. Lif alanı, tüm zamanların kişisel rekorları ve birden fazla kaydedilmiş beslenme planı henüz yoktur.
- Supabase canlı bağlantısı ve Vercel dağıtımı bu ortamda test edilmedi. JavaScript sözdizimi ve hesaplama modülü yerel Node ile kontrol edildi. npm bağımlılıkları çevrimdışı önbellekte bulunmadığından üretim build testi gerçekleştirilemedi.
