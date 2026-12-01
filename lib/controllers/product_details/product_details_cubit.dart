import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/product_model.dart';
import 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit({ProductModel? product})
      : super(ProductDetailsState(
          currentProduct: product,
          productTitle: product?.title ?? 'بدلة رجالية رصاصي فاخرة',
          productSubtitle: product?.subtitle ?? 'بدلة كلاسيكية',
          productRating: product?.rating ?? '4.8',
          productReviews: product?.reviews ?? '(124 تقييم)',
          basePrice: _parsePrice(product?.price) ?? 1800,
          originalPrice: (_parsePrice(product?.price) ?? 1800) + 400,
          productImages: product != null
              ? [
                  product.image,
                  'assets/images/black_suit.jpg',
                  'assets/images/blue_suit.jpg',
                  'assets/images/suit.png',
                ]
              : const [
                  'assets/images/suit.png',
                  'assets/images/black_suit.jpg',
                  'assets/images/blue_suit.jpg',
                  'assets/images/hero_banner.jpg',
                ],
        ));

  static int? _parsePrice(String? priceStr) {
    if (priceStr == null) return null;
    final digits = priceStr.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(digits);
  }

  void selectImage(int index) {
    if (state.selectedImageIndex != index) {
      emit(state.copyWith(selectedImageIndex: index));
    }
  }

  void selectColor(int index) {
    if (state.selectedColorIndex != index) {
      emit(state.copyWith(selectedColorIndex: index));
    }
  }

  void incrementQuantity() {
    emit(state.copyWith(quantity: state.quantity + 1));
  }

  void decrementQuantity() {
    if (state.quantity > 1) {
      emit(state.copyWith(quantity: state.quantity - 1));
    }
  }

  void toggleSimilarFavorite(int id) {
    final updated = Set<int>.from(state.favoriteSimilarProducts);
    if (updated.contains(id)) {
      updated.remove(id);
    } else {
      updated.add(id);
    }
    emit(state.copyWith(favoriteSimilarProducts: updated));
  }
}
