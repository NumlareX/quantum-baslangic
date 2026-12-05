# Yerel test sonuçları

Kaynak: kullanıcının 5 Aralık 2026 tarihli bildirimleri; bağımsız olarak doğrulanmadı.

Ortam: Remix VM. Son önerilen derleme ayarları: Solidity 0.8.24, Paris, optimizasyon kapalı; gerçek ayarları ekran görüntüsüyle doğrula.

## İP 21
| Deneme | Beklenen | Bildirilen |
|---|---|---|
| İlk kayıt | Kabul, 1 | Uyumlu |
| Tekrar | Ret, 1 | Uyumlu |
| Boş ad | Ret, 1 | Uyumlu |
| İkinci ve üçüncü kayıt | Kabul, 3 | Uyumlu |
| Dördüncü kayıt | Ret, 3 | Uyumlu |

## İP 22
| Deneme | Bildirilen |
|---|---|
| Görevli kayıtlı kişiye giriş | Başarılı |
| Yetkisiz giriş | Ret |
| Kayıtsız kişiye giriş | Ret |
| Tekrar giriş | Ret |
| Event ve durum kontrolü | Beklenenle uyumlu |

Bu testler birleştirilmiş QuantumEvent sürümünde yapıldı. V1 ve V2 sonradan hazırlanan ayrı eğitim sürümleridir; henüz ayrı ayrı test edilmedi. Ekran görüntülerini ekle.

## Kavramlar
msg.sender çağrıyı yapan adrestir. Mapping adresleri kayıt bilgilerine eşler. Bir kişi birden çok adres kullanabileceğinden adres sınırı kişi sınırı değildir. Yetki sözleşmede kontrol edilmelidir; arayüz dışından da fonksiyon çağrılabilir.
