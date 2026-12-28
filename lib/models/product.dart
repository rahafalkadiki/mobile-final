class Product {
  final int id;
  final String title;
  final String description;
  final String thumbnail;
  final double rating;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['name'] as String,
      // Only the details request sends a description.
      description: json['description_raw'] as String? ?? '',
      thumbnail: json['background_image'] as String? ?? '',
      rating: (json['rating'] as num).toDouble(),
    );
  }
}
