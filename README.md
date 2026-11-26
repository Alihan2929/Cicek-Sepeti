# 🌸 Çiçek Sepeti

ASP.NET Web Forms ve Microsoft SQL Server ile geliştirilmiş bir çevrimiçi çiçek satış uygulaması. Müşteriler çiçekleri inceleyip sepete ekleyebilir, sipariş verebilir, yorum ve puan bırakabilir; kullanıcılar kendi çiçeklerini satışa çıkarabilir; yöneticiler ise ürünleri, kullanıcıları ve satışları panelden yönetir.

## Özellikler

**Müşteri**
- Kayıt olma ve giriş yapma
- Çiçekleri ortalama puanlarıyla listeleme, en iyi puanlı çiçekleri görme
- Sepete ekleme / sepetten çıkarma, adres bilgisiyle sipariş verme
- Favorilere ekleme ve favorilerden sepete gönderme
- Siparişlerini görüntüleme, satın aldığı çiçeklere yorum ve 1–5 arası puan verme
- Kendi çiçeğini satışa çıkarma ve stoğunu güncelleme

**Yönetici**
- Toplam satış, toplam kazanç ve aktif kullanıcı sayısını gösteren panel
- Satışa çıkarılan çiçekleri onaylama, ürünleri pasife alma
- Kullanıcıları engelleme ve engeli kaldırma
- Çiçeklere yüzde indirim uygulama
- En çok satan çiçekleri görüntüleme

## Kullanılan Teknolojiler

- C# / ASP.NET Web Forms (.NET Framework 4.7.2)
- Microsoft SQL Server (ADO.NET, `SqlCommand` ile parametreli sorgular)
- Saklı yordamlar (`sp_SepeteEkle`, `sp_FavoriEkle`, `sp_SepettenCikar`, `sp_FiyatGuncelle`, `sp_CicekPasifYap`)
- Kullanıcı tanımlı fonksiyonlar (`fn_OrtalamaPuan`, `fn_YuksekPuanlilar`, `fn_SepetToplam`)
- View (`View_EnCoksatanlar`)

## Veritabanı

Tablolar: `Kullanicilar`, `Cicekler`, `Sepet`, `Favoriler`, `Siparis`, `Yorumlar`

![ER Diyagramı](docs/ErDiyagrami.png)

## Kurulum

**Gereksinimler:** Visual Studio 2022, Microsoft SQL Server (Express yeterli), SQL Server Management Studio (SSMS)

1. Repoyu klonlayın:
   ```bash
   git clone https://github.com/Alihan2929/Cicek-Sepeti.git
   ```
2. `Proje` adlı veritabanını SSMS ile oluşturun (yedek dosyasını *Restore Database* ile geri yükleyerek).
   > Not: Veritabanı yedeği bu repoda bulunmamaktadır.
3. `Çiçek Sepeti/SqlBaglanti.cs` dosyasındaki bağlantı dizesini kendi SQL Server sunucunuza göre düzenleyin:
   ```csharp
   "Data Source=SUNUCU_ADINIZ\\SQLEXPRESS;Initial Catalog=Proje;Integrated Security=True;TrustServerCertificate=True"
   ```
4. `Çiçek Sepeti.sln` dosyasını Visual Studio ile açın ve projeyi çalıştırın (F5).

## Proje Yapısı

| Sayfa | Açıklama |
|---|---|
| `AnaSayfa.aspx` | Ziyaretçi ana sayfası |
| `GirisYap.aspx`, `KayıtOl.aspx` | Giriş ve kayıt |
| `MusteriSayfa.aspx` | Müşteri ana sayfası |
| `EnIyiler.aspx` | Yüksek puanlı çiçekler |
| `Favoriler.aspx` | Favori çiçekler |
| `SatınAl.aspx` | Sepet ve sipariş |
| `Siparislerim.aspx` | Sipariş geçmişi |
| `Yorumlar.aspx`, `YorumlarıGör.aspx` | Yorum yazma ve görüntüleme |
| `Satis.aspx`, `Ciceklerim.aspx` | Çiçek satışa çıkarma ve stok yönetimi |
| `AdminSayfa.aspx` | Yönetici paneli |
| `SatisOnay.aspx`, `AdminCicek.aspx` | Ürün onaylama ve pasife alma |
| `Kullanicilar.aspx`, `EngelliKullanicilar.aspx` | Kullanıcı yönetimi |
| `İndirimUygula.aspx` | İndirim uygulama |
| `EnCokSatanlar.aspx` | En çok satanlar |
