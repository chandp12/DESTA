import 'package:petshop_app/models/product_model.dart';

class ApiService {
  ApiService._internal();

  static final ApiService _instance = ApiService._internal();

  factory ApiService() => _instance;

  final List<Product> _products = [
    Product(
      id: 'p1',
      name: 'Caramel Latte',
      description: 'Espresso lembut dengan susu steamed, caramel premium, dan sentuhan manis hangat yang sempurna untuk santai.',
      price: 39000,
      category: 'Latte',
      stock: 12,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p2',
      name: 'Vanilla Latte',
      description: 'Kombinasi espresso dan syrup vanilla yang halus dengan foam susu yang creamy.',
      price: 41000,
      category: 'Latte',
      stock: 20,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1517705008128-361805f42e86?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p3',
      name: 'Cappuccino',
      description: 'Espresso klasik dengan foam susu tebal dan cocoa powder yang elegant.',
      price: 36000,
      category: 'Cappuccino',
      stock: 8,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1572442388796-11668a67e53d?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p4',
      name: 'Americano',
      description: 'Espresso yang disajikan dengan air panas untuk rasa bold dan clean finish.',
      price: 30000,
      category: 'Americano',
      stock: 15,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p5',
      name: 'Hazelnut Latte',
      description: 'Latte premium dengan aroma hazelnut yang kaya dan rasa lembut yang memanjakan.',
      price: 43000,
      category: 'Latte',
      stock: 9,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1521305916504-4a1121188589?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p6',
      name: 'Mocha',
      description: 'Espresso dipadukan cokelat premium dan susu untuk rasa yang kaya dan nikmat.',
      price: 42000,
      category: 'Mocha',
      stock: 10,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p7',
      name: 'Matcha Latte',
      description: 'Minuman hijau matcha yang lembut dan fresh, disajikan dengan susu hangat.',
      price: 38000,
      category: 'Non Coffee',
      stock: 7,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p8',
      name: 'Chocolate Milk',
      description: 'Susu cokelat hangat yang creamy, cocok untuk teman santai atau dessert.',
      price: 28000,
      category: 'Chocolate',
      stock: 18,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p9',
      name: 'Strawberry Tea',
      description: 'Tea segar dengan buah strawberry dan aroma floral yang menenangkan.',
      price: 32000,
      category: 'Tea',
      stock: 11,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1499638673689-79a0b5115d87?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p10',
      name: 'Croissant',
      description: 'Pastry flaky yang renyah dengan lapisan butter premium, cocok dipadukan kopi.',
      price: 24000,
      category: 'Pastry',
      stock: 14,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p11',
      name: 'Cheesecake',
      description: 'Cheesecake lembut dengan topping berry yang segar dan manis.',
      price: 35000,
      category: 'Cake',
      stock: 6,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1533134242443-d4fd215305ad?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p12',
      name: 'Brownies',
      description: 'Brownies fudgy dengan rasa cokelat intens yang nikmat untuk dinikmati kapan saja.',
      price: 22000,
      category: 'Snack',
      stock: 13,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1606312619070-d48b4c652a52?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p13',
      name: 'Donut',
      description: 'Donut lembut dengan glaze manis dan topping yang menggoda.',
      price: 20000,
      category: 'Snack',
      stock: 16,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=700&q=80',
    ),
    Product(
      id: 'p14',
      name: 'Cookies',
      description: 'Cookies crunchy dengan citarasa butter dan cokelat yang sangat cocok untuk ngemil.',
      price: 18000,
      category: 'Snack',
      stock: 17,
      ownerName: 'Coffee Shop Admin',
      imageUrl: 'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&w=700&q=80',
    ),
  ];

  Future<List<Product>> getProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return List<Product>.from(_products);
  }

  Future<Product> addProduct(Product product) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _products.add(product);
    return product;
  }

  Future<Product> updateProduct(Product product) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final index = _products.indexWhere((item) => item.id == product.id);
    if (index >= 0) {
      _products[index] = product;
    }
    return product;
  }

  Future<void> deleteProduct(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _products.removeWhere((item) => item.id == id);
  }
}
