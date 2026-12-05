# İP 20–25 test kontrol listesi

> Kanıt kutularını yalnızca testi gerçekten yaptıktan sonra işaretleyin. Bu dosya tek başına test yapıldığını kanıtlamaz.

## İP 20 – İlk yerel sürüm
- [ ] Sözleşme Remix VM üzerinde derlendi.
- [ ] Yerel ortamda deploy edildi.
- [ ] İki farklı hesapla takma ad kaydı yapıldı.
- [ ] Her iki hesabın kaydı ayrı ayrı okundu.
- [ ] `msg.sender` ve mapping açıklaması yazıldı.

## İP 21 – Kayıt kuralları
- [ ] Boş takma ad reddedildi.
- [ ] Aynı adresin ikinci kaydı reddedildi.
- [ ] İkinci ve üçüncü kayıt kabul edildi.
- [ ] Dördüncü kayıt kapasite nedeniyle reddedildi.
- [ ] Reddedilen işlemlerde sayaç değişmedi.

## İP 22 – Görevli ve giriş kontrolü
- [ ] Deploy eden hesap görevli olarak doğrulandı.
- [ ] Görevli kayıtlı katılımcıya giriş verdi.
- [ ] Görevli olmayan hesap reddedildi.
- [ ] Kayıtsız adres reddedildi.
- [ ] Aynı katılımcıya ikinci giriş reddedildi.
- [ ] Event kayıtları incelendi.

## İP 23 – Sepolia
- [ ] Yerel testler tamamlandı.
- [ ] Sepolia test ETH bakiyesi kontrol edildi.
- [ ] Son sürüm eğitim hesabıyla deploy edildi.
- [ ] Sözleşme adresi ve deploy tx hash kaydedildi.
- [ ] İkinci eğitim hesabıyla kayıt yapıldı.
- [ ] Görevli hesabıyla giriş verildi.
- [ ] Explorer üzerinden işlemler kontrol edildi.

## İP 24–25 – Web arayüzü
- [ ] `config.js` adres ve ABI ile dolduruldu.
- [ ] Cüzdan bağlantısı test edildi.
- [ ] Yanlış ağda işlem engellendi.
- [ ] Etkinlik adı, kapasite ve kayıt sayısı görüntülendi.
- [ ] Kayıt ve giriş durumları görüntülendi.
- [ ] İmza reddi, tekrar kayıt ve kapasite doluluğu denendi.
- [ ] Hesap değişiminde arayüz yenilendi.
- [ ] İşlem hash'i ve receipt sonucu doğru gösterildi.
