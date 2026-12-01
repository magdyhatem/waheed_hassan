import 'package:flutter_test/flutter_test.dart';
import 'package:waheed_hassan/controllers/category_products/category_products_cubit.dart';
import 'package:waheed_hassan/controllers/favorites/favorites_cubit.dart';
import 'package:waheed_hassan/controllers/suit_measurements/suit_measurements_cubit.dart';
import 'package:waheed_hassan/controllers/suit_measurements/suit_measurements_state.dart';
import 'package:waheed_hassan/models/product_model.dart';

void main() {
  group('FavoritesCubit', () {
    test('toggles favorite product add and remove', () {
      final cubit = FavoritesCubit();
      const testProduct = ProductModel(
        id: 99,
        title: 'بدلة تجريبية',
        subtitle: 'وصف',
        price: '2,000 ج.م',
        rating: '4.8',
        reviews: '(10)',
        image: 'assets/images/black_suit.jpg',
      );

      expect(cubit.state.isFavorite(99), isFalse);

      cubit.toggleFavorite(testProduct);
      expect(cubit.state.isFavorite(99), isTrue);

      cubit.toggleFavorite(testProduct);
      expect(cubit.state.isFavorite(99), isFalse);

      cubit.close();
    });
  });

  group('CategoryProductsCubit', () {
    test('filters products by search query and price/subCategory', () {
      final cubit = CategoryProductsCubit();
      expect(cubit.state.filteredProducts.length, 4);

      cubit.searchProducts('سهرة');
      expect(cubit.state.filteredProducts.length, 1);
      expect(cubit.state.filteredProducts.first.title, contains('سهرة'));

      cubit.searchProducts('');
      expect(cubit.state.filteredProducts.length, 4);

      cubit.applyFilter(subCategory: 'الكل', maxPrice: 2400, size: '50');
      expect(cubit.state.filteredProducts.length, 1);
      expect(cubit.state.filteredProducts.first.id, 3);

      cubit.close();
    });
  });

  group('SuitMeasurementsCubit', () {
    test('steps through 4 steps, applies quick sizes, and confirms', () {
      final cubit = SuitMeasurementsCubit();
      expect(cubit.state.currentStep, 0);

      cubit.selectJacketQuickSize('XL');
      expect(cubit.state.measurements.jacketQuickSize, 'XL');
      expect(cubit.state.measurements.chest, '104');

      cubit.nextStep();
      expect(cubit.state.currentStep, 1);

      cubit.selectShirtQuickSize('L');
      expect(cubit.state.measurements.neck, '41');

      cubit.nextStep();
      expect(cubit.state.currentStep, 2);

      cubit.selectPantsQuickSize('34');
      expect(cubit.state.measurements.waist, '86');

      cubit.nextStep();
      expect(cubit.state.currentStep, 3);

      cubit.confirmMeasurements();
      expect(cubit.state.status, SuitMeasurementsStatus.saved);

      cubit.close();
    });
  });
}
