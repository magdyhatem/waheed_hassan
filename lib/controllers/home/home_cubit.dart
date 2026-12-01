import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/category_model.dart';
import '../../models/product_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState()) {
    loadHomeData();
  }

  void loadHomeData() {
    emit(state.copyWith(status: HomeStatus.loading));

    const defaultCategories = [
      CategoryModel(icon: 'assets/icons/suts.svg', title: 'بدلات'),
      CategoryModel(title: 'قمصان', icon: 'assets/icons/shirt.svg'),
      CategoryModel(title: 'اكسسوارات', icon: 'assets/icons/tie.svg'),
      CategoryModel(icon: 'assets/icons/shoe.svg', title: 'أحذية'),
    ];

    const defaultProducts = [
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
      ProductModel(
        id: 3,
        title: 'بدلة كلاسيكية سوداء',
        subtitle: 'صوف إيطالي فاخر',
        price: '2,450 ج.م',
        rating: '4.9',
        reviews: '(128)',
        image: 'assets/images/black_suit.jpg',
      ),
      ProductModel(
        id: 4,
        title: 'بدلة كلاسيكية كحلي',
        subtitle: 'صوف إيطالي فاخر',
        price: '2,450 ج.م',
        rating: '4.9',
        reviews: '(128)',
        image: 'assets/images/blue_suit.jpg',
      ),
    ];

    emit(state.copyWith(
      status: HomeStatus.success,
      categories: defaultCategories,
      products: defaultProducts,
    ));
  }

  void changeNavIndex(int index) {
    if (state.currentNavIndex != index) {
      emit(state.copyWith(currentNavIndex: index));
    }
  }

  void changeBannerIndex(int index) {
    if (state.currentBannerIndex != index) {
      emit(state.copyWith(currentBannerIndex: index));
    }
  }

  void toggleFavorite(int productId) {
    final updatedFavorites = Set<int>.from(state.favoriteProductIds);
    if (updatedFavorites.contains(productId)) {
      updatedFavorites.remove(productId);
    } else {
      updatedFavorites.add(productId);
    }
    emit(state.copyWith(favoriteProductIds: updatedFavorites));
  }
}
