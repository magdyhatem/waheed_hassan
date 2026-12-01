class ProductModel {
  final int id;
  final String title;
  final String subtitle;
  final String price;
  final String rating;
  final String reviews;
  final String image;

  const ProductModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
      price: json['price'] as String? ?? '',
      rating: json['rating'] as String? ?? '',
      reviews: json['reviews'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'price': price,
      'rating': rating,
      'reviews': reviews,
      'image': image,
    };
  }
}
