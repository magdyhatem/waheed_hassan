import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/order_model.dart';
import 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit() : super(const OrdersState());

  void selectTab(OrderFilterTab tab) {
    if (state.selectedTab != tab) {
      emit(state.copyWith(selectedTab: tab));
    }
  }

  void selectTempPeriod(String period) {
    emit(state.copyWith(tempSelectedPeriod: period));
  }

  void openFilterSheet() {
    emit(state.copyWith(tempSelectedPeriod: state.selectedPeriod));
  }

  void applyPeriodFilter() {
    emit(state.copyWith(selectedPeriod: state.tempSelectedPeriod));
  }

  void addOrder(OrderModel order) {
    final updated = List<OrderModel>.from(state.allOrders)..insert(0, order);
    emit(state.copyWith(allOrders: updated));
  }
}
