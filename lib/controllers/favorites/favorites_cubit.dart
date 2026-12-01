import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/product_model.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit()
      : super(const FavoritesState(
          favoriteProducts: [
            ProductModel(
              id: 1,
              title: 'بدلة كلاسيكية سوداء',
              subtitle: 'صوف إيطالي فاخر',
              price: '2,450 ج.م',
              rating: '4.9',
              reviews: '(128)',
              image: 'assets/images/black_suit.jpg',
            ),
            ProductModel(
              id: 2,
              title: 'بدلة كلاسيكية كحلي',
              subtitle: 'صوف إيطالي فاخر',
              price: '2,450 ج.م',
              rating: '4.9',
              reviews: '(128)',
              image: 'assets/images/blue_suit.jpg',
            ),
          ],
        ));

  void toggleFavorite(ProductModel product) {
    final updated = List<ProductModel>.from(state.favoriteProducts);
    final existingIndex = updated.indexWhere((p) => p.id == product.id);
    if (existingIndex >= 0) {
      updated.removeAt(existingIndex);
    } else {
      updated.add(product);
    }
    emit(state.copyWith(favoriteProducts: updated));
  }

  void removeFavoriteById(int productId) {
    final updated =
        state.favoriteProducts.where((p) => p.id != productId).toList();
    emit(state.copyWith(favoriteProducts: updated));
  }
}
