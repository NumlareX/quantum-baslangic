# İP 12 — Yerel kriptografi deneyi

index.html dosyasını tarayıcıda açın. Ethers 6.13.5 kütüphanesi CDN üzerinden yüklenir; ilk yükleme internet gerektirir. Uygulama kodu gizli verileri ağ üzerinden gönderen bir çağrı içermez; CDN bağımlılığı bağımsız olarak denetlenmemiştir. Gerçek varlıklar için kullanmayın.

- `crypto.getRandomValues(new Uint8Array(16))`: 128 bit entropi.
- `Mnemonic.fromEntropy(entropy, '')`: BIP39 checksum ve İngilizce 12 kelime, boş passphrase.
- `computeSeed()`: BIP39 PBKDF2 ile 512 bit seed.
- `HDNodeWallet.fromSeed(seed).derivePath(path)`: BIP32 anahtar ağacı ve BIP44 Ethereum yolu.
- `privateKey`: seçilen hesabın özel anahtarı.
- `SigningKey.computePublicKey(..., false)`: secp256k1 açık anahtarı.
- `address`: açık anahtarın Keccak-256 özetinin son 20 baytı ve EIP-55 gösterimi.

Mnemonic bir anahtar ağacını yeniden üretmeye yararken private key tek bir hesabın imza anahtarıdır. Gizli değerleri GitHub, ekran görüntüsü veya mesajlara eklemeyin. Temizle düğmesi ekranı temizler; güvenli bellek silme garantisi vermez.

Test durumu: tarayıcıda kullanıcı tarafından doğrulanacak. Resmî test vektörü deneyi yapılmadı.
