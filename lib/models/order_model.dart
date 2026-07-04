class OrderModel {
  OrderModel({
    required this.orderId,
    required this.productName,
    required this.productPrice,
    required this.quantity,
    required this.totalPrice,
    required this.buyerName,
    required this.buyerPhone,
    required this.buyerAddress,
    required this.notes,
    required this.paymentMethod,
    required this.orderDate,
  });

  final String orderId;
  final String productName;
  final double productPrice;
  final int quantity;
  final double totalPrice;
  final String buyerName;
  final String buyerPhone;
  final String buyerAddress;
  final String notes;
  final String paymentMethod;
  final DateTime orderDate;

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'productName': productName,
      'productPrice': productPrice,
      'quantity': quantity,
      'totalPrice': totalPrice,
      'buyerName': buyerName,
      'buyerPhone': buyerPhone,
      'buyerAddress': buyerAddress,
      'notes': notes,
      'paymentMethod': paymentMethod,
      'orderDate': orderDate.toIso8601String(),
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      orderId: map['orderId'] as String,
      productName: map['productName'] as String,
      productPrice: (map['productPrice'] as num).toDouble(),
      quantity: map['quantity'] as int,
      totalPrice: (map['totalPrice'] as num).toDouble(),
      buyerName: map['buyerName'] as String,
      buyerPhone: map['buyerPhone'] as String,
      buyerAddress: map['buyerAddress'] as String,
      notes: map['notes'] as String,
      paymentMethod: map['paymentMethod'] as String,
      orderDate: DateTime.parse(map['orderDate'] as String),
    );
  }
}
