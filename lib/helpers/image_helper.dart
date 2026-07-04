import 'package:petshop_app/models/product_model.dart';

class ImageHelper {
  static String getImagePath(Product product) {
    final nameLower = product.name.toLowerCase();
    final categoryLower = product.category.toLowerCase();

    // Shampo Perawatan Kucing
    if (nameLower.contains('shampoo') && nameLower.contains('kucing')) {
      return 'lib/pages/assets/images/sampo kucing.jpeg';
    }
    // Royal Canin Kucing atau Makanan Kucing
    else if ((nameLower.contains('royal canin') && nameLower.contains('kucing')) ||
        (categoryLower.contains('kucing') && nameLower.contains('kucing'))) {
      return 'lib/pages/assets/images/makan kucing.jpeg';
    }
    // Makanan Anjing atau Puppy
    else if ((nameLower.contains('anjing') || nameLower.contains('puppy')) ||
        (categoryLower.contains('anjing'))) {
      return 'lib/pages/assets/images/makan dog.jpeg';
    }
    // Default: untuk produk lain
    return '';
  }

  static bool hasLocalImage(Product product) {
    return getImagePath(product).isNotEmpty;
  }
}
