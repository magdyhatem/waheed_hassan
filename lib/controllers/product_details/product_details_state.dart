import 'package:flutter/material.dart';
import '../../models/color_option_model.dart';
import '../../models/product_model.dart';

@immutable
class ProductDetailsState {
  final ProductModel? currentProduct;
  final String productTitle;
  final String productSubtitle;
  final String productRating;
  final String productReviews;
  final int selectedImageIndex;
  final int selectedColorIndex;
  final int quantity;
  final int basePrice;
  final int originalPrice;
  final List<String> productImages;
  final List<ColorOptionModel> colorOptions;
  final List<ProductModel> similarProducts;
  final Set<int> favoriteSimilarProducts;

  const ProductDetailsState({
    this.currentProduct,
    this.productTitle = 'بدلة رجالية رصاصي فاخرة',
    this.productSubtitle = 'بدلة كلاسيكية',
    this.productRating = '4.8',
    this.productReviews = '(124 تقييم)',
    this.selectedImageIndex = 0,
    this.selectedColorIndex = 0,
    this.quantity = 1,
    this.basePrice = 1800,
    this.originalPrice = 2200,
    this.productImages = const [
      'assets/images/suit.png',
      'assets/images/black_suit.jpg',
      'assets/images/blue_suit.jpg',
      'assets/images/hero_banner.jpg',
    ],
    this.colorOptions = const [
      ColorOptionModel(name: 'رصاصي داكن', color: Color(0xFF38404E)),
      ColorOptionModel(name: 'كحلي داكن', color: Color(0xFF1D294D)),
      ColorOptionModel(name: 'أسود ملكي', color: Color(0xFF18181B)),
      ColorOptionModel(name: 'بيج كلاسيك', color: Color(0xFFC7AB8B)),
    ],
    this.similarProducts = const [
      ProductModel(
        id: 101,
        title: 'بدلة كلاسيكية سوداء',
        subtitle: 'صوف إيطالي فاخر',
        price: '2,450 ج.م',
        rating: '4.9',
        reviews: '(128)',
        image: 'assets/images/black_suit.jpg',
      ),
      ProductModel(
        id: 102,
        title: 'بدلة كلاسيكية كحلي',
        subtitle: 'صوف إيطالي فاخر',
        price: '2,450 ج.م',
        rating: '4.9',
        reviews: '(128)',
        image: 'assets/images/blue_suit.jpg',
      ),
      ProductModel(
        id: 103,
        title: 'بدلة كلاسيكية رصاصي',
        subtitle: 'صوف إيطالي فاخر',
        price: '2,350 ج.م',
        rating: '4.8',
        reviews: '(96)',
        image: 'assets/images/suit.png',
      ),
    ],
    this.favoriteSimilarProducts = const {},
  });

  int get totalPrice => basePrice * quantity;
  int get totalOriginalPrice => originalPrice * quantity;

  ProductDetailsState copyWith({
    ProductModel? currentProduct,
    String? productTitle,
    String? productSubtitle,
    String? productRating,
    String? productReviews,
    int? selectedImageIndex,
    int? selectedColorIndex,
    int? quantity,
    int? basePrice,
    int? originalPrice,
    List<String>? productImages,
    Set<int>? favoriteSimilarProducts,
  }) {
    return ProductDetailsState(
      currentProduct: currentProduct ?? this.currentProduct,
      productTitle: productTitle ?? this.productTitle,
      productSubtitle: productSubtitle ?? this.productSubtitle,
      productRating: productRating ?? this.productRating,
      productReviews: productReviews ?? this.productReviews,
      selectedImageIndex: selectedImageIndex ?? this.selectedImageIndex,
      selectedColorIndex: selectedColorIndex ?? this.selectedColorIndex,
      quantity: quantity ?? this.quantity,
      basePrice: basePrice ?? this.basePrice,
      originalPrice: originalPrice ?? this.originalPrice,
      productImages: productImages ?? this.productImages,
      colorOptions: colorOptions,
      similarProducts: similarProducts,
      favoriteSimilarProducts:
          favoriteSimilarProducts ?? this.favoriteSimilarProducts,
    );
  }
}
