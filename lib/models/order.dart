import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kenz_cake/models/cart_item.dart';
import 'package:kenz_cake/models/delivery_address.dart';

class Order {
  final String id;
  final String userId;
  final List<CartItem> items;
  final double totalAmount;
  final DeliveryAddress deliveryAddress;
  final String paymentMethod;
  final DateTime orderDate;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.orderDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'totalAmount': totalAmount,
      'deliveryAddress': deliveryAddress.toMap(),
      'paymentMethod': paymentMethod,
      'orderDate': Timestamp.fromDate(orderDate),
    };
  }

  factory Order.fromMap(Map<String, dynamic> map, String documentId) {
    return Order(
      id: documentId,
      userId: map['userId'],
      items: (map['items'] as List)
          .map((item) => CartItem.fromMap(item))
          .toList(),
      totalAmount: map['totalAmount'],
      deliveryAddress: DeliveryAddress.fromMap(map['deliveryAddress']),
      paymentMethod: map['paymentMethod'],
      orderDate: (map['orderDate'] as Timestamp).toDate(),
    );
  }
}
