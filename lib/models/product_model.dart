class Product {
  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.stock,
    this.isAvailable = true,
    this.ownerName = 'Petshop Admin',
    this.imageUrl = 'https://images.unsplash.com/photo-1517423440428-a5a00ad493e8?auto=format&fit=crop&w=600&q=80',
  });

  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final int stock;
  final bool isAvailable;
  final String ownerName;
  final String imageUrl;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'stock': stock,
      'isAvailable': isAvailable,
      'ownerName': ownerName,
      'imageUrl': imageUrl,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      category: map['category'] as String,
      stock: map['stock'] as int,
      isAvailable: map['isAvailable'] as bool? ?? true,
      ownerName: map['ownerName'] as String? ?? 'Petshop Admin',
      imageUrl: map['imageUrl'] as String? ?? 'https://images.unsplash.com/photo-1517423440428-a5a00ad493e8?auto=format&fit=crop&w=600&q=80',
    );
  }
}
