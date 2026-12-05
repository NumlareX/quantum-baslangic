# Quantum Team – Etkinlik Kayıt DApp (başlangıç projesi)

Bu depo, Quantum Team oryantasyon iş paketindeki İP 20–25 için geliştirilen eğitim amaçlı etkinlik kayıt uygulamasının başlangıç projesidir.

## İçerik
- `contracts/QuantumEvent.sol`: Etkinlik, kapasite, katılımcı kaydı, görevli kontrolü ve event'ler.
- `app/index.html`: MetaMask bağlantılı basit web arayüzü (ethers.js v6).
- `app/config.example.js`: Sözleşme adresi ve ABI yapılandırması için örnek.
- `wallet-lab/index.html`: Yalnızca eğitim/test için tarayıcıda cüzdan oluşturma laboratuvarı.
- `docs/TEST-CHECKLIST.md`: İP 20–25 test kontrol listesi.

## Önemli güvenlik notları
1. Yalnızca yerel ağ ve Ethereum Sepolia test ağı kullanın. Gerçek para veya gerçek varlık kullanmayın.
2. Kurtarma kelimelerini (mnemonic), seed'i ve private key'i kimseyle paylaşmayın; GitHub'a, ekran görüntüsüne veya sohbete koymayın.
3. `wallet-lab` sayfası hassas test verisi gösterebilir. Sayfayı çevrimdışı/yerel ortamda açın; ekran görüntüsü alırken gizli alanları kapalı tutun.
4. Bu proje denetlenmiş veya üretim için güvenli bir finansal uygulama değildir.
5. İP 16'daki takım sözleşmesine gerçek ad-soyad kaydı herkese açık ve geri alınamaz olabilir. İşlemi göndermeden önce takım yetkilisinden doğrulama alın. Bu başlangıç projesi senin adına zincire işlem göndermez.

## Hızlı başlangıç
1. `contracts/QuantumEvent.sol` dosyasını Remix IDE'de açın.
2. Önce Remix VM (yerel test ortamı) seçiliyken derleyip deploy edin.
3. İki farklı test hesabıyla kayıt, kapasite ve görevli senaryolarını deneyin.
4. Sepolia'ya geçmeden önce tüm yerel testleri tamamlayın.
5. Sepolia deploy işleminden sonra sözleşme adresini ve ABI'yi `app/config.js` dosyasına ekleyin. `config.js` dosyasını GitHub'a koyabilirsiniz; içinde gizli anahtar bulunmamalıdır.
6. `app/index.html` dosyasını bir statik sunucuyla açın. MetaMask mobil tarayıcı/uyumlu tarayıcı gerektirir. Sadece tablet tarayıcısında dosyaya çift dokunarak açmak bazı tarayıcılarda çalışmayabilir.

## Web arayüzünü yapılandırma
`app/config.example.js` dosyasını `app/config.js` adıyla kopyalayın. `CONTRACT_ADDRESS` alanına kendi Sepolia sözleşme adresinizi yazın. `ABI` alanına Remix derlemesinden alınan ABI'yi yapıştırın.

## Durum
Bu dosyalar proje iskeletidir. Henüz gerçek zincirde deploy edilmemiş, cüzdanla test edilmemiş veya Etherscan'de doğrulanmamıştır. Bu işlemlerin kanıtı ancak senin cihazında gerçekten yapıldığında eklenmelidir.
