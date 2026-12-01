import 'product_model.dart';

class CartItemModel {
  final ProductModel product;
  final int quantity;
  final String? selectedColor;
  final String? selectedSize;
  final String orderType;

  const CartItemModel({
    required this.product,
    this.quantity = 1,
    this.selectedColor,
    this.selectedSize,
    this.orderType = 'إيجار',
  });

  CartItemModel copyWith({
    ProductModel? product,
    int? quantity,
    String? selectedColor,
    String? selectedSize,
    String? orderType,
  }) {
    return CartItemModel(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
      orderType: orderType ?? this.orderType,
    );
  }
}
