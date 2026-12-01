import 'package:flutter/foundation.dart';
import '../../models/cart_item_model.dart';

enum CartStatus { initial, loading, empty, loaded, error }

@immutable
class CartState {
  final CartStatus status;
  final List<CartItemModel> items;
  final String? promoCode;
  final double discount;
  final String? errorMessage;

  const CartState({
    this.status = CartStatus.empty,
    this.items = const [],
    this.promoCode,
    this.discount = 0.0,
    this.errorMessage,
  });

  bool get isEmpty => items.isEmpty;

  int get totalItemsCount {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  double get subtotal {
    return items.fold(0.0, (sum, item) {
      final priceNum = double.tryParse(
            item.product.price.replaceAll(RegExp(r'[^0-9.]'), ''),
          ) ??
          0.0;
      return sum + (priceNum * item.quantity);
    });
  }

  double get shippingFee => isEmpty ? 0.0 : 60.0;

  double get total {
    final amount = subtotal + shippingFee - discount;
    return amount < 0 ? 0.0 : amount;
  }

  CartState copyWith({
    CartStatus? status,
    List<CartItemModel>? items,
    String? promoCode,
    double? discount,
    String? errorMessage,
    bool clearPromo = false,
  }) {
    return CartState(
      status: status ?? this.status,
      items: items ?? this.items,
      promoCode: clearPromo ? null : (promoCode ?? this.promoCode),
      discount: clearPromo ? 0.0 : (discount ?? this.discount),
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
