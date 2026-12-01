import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/cart_item_model.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  void addItem(CartItemModel newItem) {
    final items = List<CartItemModel>.from(state.items);
    final existingIndex = items.indexWhere((item) =>
        item.product.id == newItem.product.id &&
        item.selectedColor == newItem.selectedColor &&
        item.selectedSize == newItem.selectedSize &&
        item.orderType == newItem.orderType);

    if (existingIndex >= 0) {
      final existing = items[existingIndex];
      items[existingIndex] = existing.copyWith(
        quantity: existing.quantity + newItem.quantity,
      );
    } else {
      items.add(newItem);
    }

    _emitWithUpdatedItems(items);
  }

  void updateQuantity(int index, int newQuantity) {
    if (index < 0 || index >= state.items.length) return;
    final items = List<CartItemModel>.from(state.items);
    if (newQuantity <= 0) {
      items.removeAt(index);
    } else {
      items[index] = items[index].copyWith(quantity: newQuantity);
    }
    _emitWithUpdatedItems(items);
  }

  void removeItem(int index) {
    if (index < 0 || index >= state.items.length) return;
    final items = List<CartItemModel>.from(state.items);
    items.removeAt(index);
    _emitWithUpdatedItems(items);
  }

  void _emitWithUpdatedItems(List<CartItemModel> items) {
    final nextState = state.copyWith(
      status: items.isEmpty ? CartStatus.empty : CartStatus.loaded,
      items: items,
      clearPromo: items.isEmpty,
    );
    if (items.isNotEmpty && state.promoCode != null) {
      emit(nextState.copyWith(
        discount: (nextState.subtotal * 0.10).roundToDouble(),
      ));
    } else {
      emit(nextState);
    }
  }

  bool applyPromoCode(String code) {
    final trimmed = code.trim();
    if (trimmed.isEmpty || state.isEmpty) {
      return false;
    }
    final discountAmount = (state.subtotal * 0.10).roundToDouble();
    emit(state.copyWith(
      promoCode: trimmed,
      discount: discountAmount,
    ));
    return true;
  }

  void clearCart() {
    emit(state.copyWith(
      status: CartStatus.empty,
      items: const [],
      clearPromo: true,
    ));
  }
}
