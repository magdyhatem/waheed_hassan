import 'package:flutter/foundation.dart';
import '../../models/order_model.dart';

enum OrderFilterTab { all, processing, delivered }

@immutable
class OrdersState {
  final OrderFilterTab selectedTab;
  final String selectedPeriod;
  final String tempSelectedPeriod;
  final List<OrderModel> allOrders;

  const OrdersState({
    this.selectedTab = OrderFilterTab.all,
    this.selectedPeriod = 'كل الفترات',
    this.tempSelectedPeriod = 'كل الفترات',
    this.allOrders = const [
      OrderModel(
        orderNumber: 'EQ-482910',
        title: 'بدلة سوداء + ملحقات',
        date: '٨ مايو ٢٠٢٦',
        itemsCount: 3,
        price: '3,475 ج.م',
        image: 'assets/images/black_suit.jpg',
        status: OrderStatus.inDelivery,
      ),
      OrderModel(
        orderNumber: 'EQ-482910',
        title: 'بدلة سوداء + ملحقات',
        date: '٨ مايو ٢٠٢٦',
        itemsCount: 3,
        price: '3,475 ج.م',
        image: 'assets/images/black_suit.jpg',
        status: OrderStatus.delivered,
      ),
      OrderModel(
        orderNumber: 'EQ-482910',
        title: 'بدلة سوداء + ملحقات',
        date: '٨ مايو ٢٠٢٦',
        itemsCount: 3,
        price: '3,475 ج.م',
        image: 'assets/images/black_suit.jpg',
        status: OrderStatus.delivered,
      ),
    ],
  });

  List<OrderModel> get filteredOrders {
    switch (selectedTab) {
      case OrderFilterTab.processing:
        return allOrders
            .where((o) =>
                o.status == OrderStatus.processing ||
                o.status == OrderStatus.inDelivery)
            .toList();
      case OrderFilterTab.delivered:
        return allOrders
            .where((o) => o.status == OrderStatus.delivered)
            .toList();
      case OrderFilterTab.all:
        return allOrders;
    }
  }

  OrdersState copyWith({
    OrderFilterTab? selectedTab,
    String? selectedPeriod,
    String? tempSelectedPeriod,
    List<OrderModel>? allOrders,
  }) {
    return OrdersState(
      selectedTab: selectedTab ?? this.selectedTab,
      selectedPeriod: selectedPeriod ?? this.selectedPeriod,
      tempSelectedPeriod: tempSelectedPeriod ?? this.tempSelectedPeriod,
      allOrders: allOrders ?? this.allOrders,
    );
  }
}
