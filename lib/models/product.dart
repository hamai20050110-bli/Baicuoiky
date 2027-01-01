
class Product {
  final int id;
  final String name;
  final String brand;
  final String category;
  final String imageUrl;
  final double price;
  final double rating;
  final String description;
  final String volume;
  final String finish;
  final String skinType;
  final List<String> shades;
  final List<int> shadeColors;

  // Danh sách nhiều ảnh của cùng một sản phẩm
  final List<String> images;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.description,
    required this.volume,
    required this.finish,
    required this.skinType,
    required this.shades,
    required this.shadeColors,
    this.images = const [],
  });

  // Nếu chưa có ảnh phụ thì sử dụng ảnh chính
  List<String> get galleryImages {
    if (images.isEmpty) {
      return [imageUrl];
    }

    return images;
  }
}
