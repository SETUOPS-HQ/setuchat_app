enum OrderStatus {
  pending,
  confirmed,
  shipped,
  delivered,
  cancelled;

  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}

class OrderModel {
  final String id;
  final String orderCode;
  final String orderType; // e.g. "BOOKING" or "REGULAR"
  final String customerName;
  final String phone;
  final String items;
  final double totalAmount;
  OrderStatus status;
  final String courierSlot;
  final String date;
  bool isSelected;

  OrderModel({
    required this.id,
    required this.orderCode,
    this.orderType = 'BOOKING',
    required this.customerName,
    required this.phone,
    required this.items,
    required this.totalAmount,
    this.status = OrderStatus.delivered,
    required this.courierSlot,
    required this.date,
    this.isSelected = false,
  });

  OrderModel copyWith({
    String? id,
    String? orderCode,
    String? orderType,
    String? customerName,
    String? phone,
    String? items,
    double? totalAmount,
    OrderStatus? status,
    String? courierSlot,
    String? date,
    bool? isSelected,
  }) {
    return OrderModel(
      id: id ?? this.id,
      orderCode: orderCode ?? this.orderCode,
      orderType: orderType ?? this.orderType,
      customerName: customerName ?? this.customerName,
      phone: phone ?? this.phone,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      courierSlot: courierSlot ?? this.courierSlot,
      date: date ?? this.date,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
