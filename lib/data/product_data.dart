import '../models/product.dart';

// Örnek ürün verileri (JSON simülasyonu)
final List<Map<String, dynamic>> productJsonData = [
  {
    "id": 1,
    "name": "Kablosuz Kulaklık",
    "description": "Aktif gürültü engelleyici özellikli, 24 saat pil ömrü sunan premium kablosuz kulaklık.",
    "price": 1499.0,
    "category": "Elektronik",
    "image": "assets/images/p1.jpg"
  },
  {
    "id": 2,
    "name": "Akıllı Saat",
    "description": "Adım sayar, nabız ölçer ve uyku takibi yapabilen akıllı asistanınız.",
    "price": 2299.0,
    "category": "Elektronik",
    "image": "assets/images/p2.jpg"
  },
  {
    "id": 3,
    "name": "Spor Ayakkabı",
    "description": "Günlük kullanım ve hafif koşular için ergonomik tasarımlı rahat ayakkabı.",
    "price": 850.0,
    "category": "Giyim",
    "image": "assets/images/p3.jpg"
  },
  {
    "id": 4,
    "name": "Sırt Çantası",
    "description": "Su geçirmez kumaş, 15 inç laptop bölmeli geniş hacimli sırt çantası.",
    "price": 450.0,
    "category": "Aksesuar",
    "image": "assets/images/p4.jpg"
  },
];

List<Product> getProducts() {
  return productJsonData.map((json) => Product.fromJson(json)).toList();
}