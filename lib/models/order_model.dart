enum OrderStatus {
  inDelivery, // قيد التوصيل
  processing, // قيد المعالجة
  delivered, // تم التسليم
}

class OrderModel {
  final String orderNumber;
  final String title;
  final String date;
  final int itemsCount;
  final String price;
  final String image;
  final OrderStatus status;

  const OrderModel({
    required this.orderNumber,
    required this.title,
    required this.date,
    required this.itemsCount,
    required this.price,
    required this.image,
    required this.status,
  });

  String get statusText {
    switch (status) {
      case OrderStatus.inDelivery:
        return 'قيد التوصيل';
      case OrderStatus.processing:
        return 'قيد المعالجة';
      case OrderStatus.delivered:
        return 'تم التسليم';
    }
  }
}
