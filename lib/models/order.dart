import 'package:flutter/material.dart';

class Order {
  final String id;
  final OrderStatus status;
  final DateTime deliveryDate;
  final CourierType courierType;

  Order({
    required this.id,
    required this.status,
    required this.deliveryDate,
    required this.courierType,
  });

  // ສ້າງ Order ຈາກ JSON (ເວລາເຊື່ອມຕໍ່ API)
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'].toString(),
      status: OrderStatus.fromString(json['order_status'] ?? 'Pending'),
      deliveryDate: DateTime.parse(
        json['delivery_date'] ?? DateTime.now().toIso8601String(),
      ),
      courierType: CourierType.fromString(json['courier_type'] ?? 'Standard'),
    );
  }

  // ປ່ຽນ Order ເປັນ JSON (ເວລາສົ່ງຂໍ້ມູນໄປ API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_status': status.stringValue,
      'delivery_date': deliveryDate.toIso8601String(),
      'courier_type': courierType.stringValue,
    };
  }

  // ສຳເນົາ Order ພ້ອມປ່ຽນບາງຄ່າ
  Order copyWith({
    String? id,
    OrderStatus? status,
    DateTime? deliveryDate,
    CourierType? courierType,
  }) {
    return Order(
      id: id ?? this.id,
      status: status ?? this.status,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      courierType: courierType ?? this.courierType,
    );
  }

  // ຂໍ້ມູນຕົວຢ່າງສຳລັບການທົດສອບ
  static List<Order> get sampleOrders {
    return [
      Order(
        id: '443',
        status: OrderStatus.delivered,
        deliveryDate: DateTime(2024, 1, 10, 9, 15),
        courierType: CourierType.express,
      ),
      Order(
        id: '234',
        status: OrderStatus.sending,
        deliveryDate: DateTime(2024, 1, 11, 9, 15),
        courierType: CourierType.overnight,
      ),
      Order(
        id: '576',
        status: OrderStatus.rejected,
        deliveryDate: DateTime(2024, 1, 12, 9, 15),
        courierType: CourierType.standard,
      ),
      Order(
        id: '865',
        status: OrderStatus.rejected,
        deliveryDate: DateTime(2024, 1, 13, 9, 15),
        courierType: CourierType.standard,
      ),
      Order(
        id: '266',
        status: OrderStatus.delivered,
        deliveryDate: DateTime(2024, 1, 14, 9, 15),
        courierType: CourierType.express,
      ),
      Order(
        id: '578',
        status: OrderStatus.sending,
        deliveryDate: DateTime(2024, 1, 15, 9, 15),
        courierType: CourierType.overnight,
      ),
      Order(
        id: '375',
        status: OrderStatus.rejected,
        deliveryDate: DateTime(2024, 1, 16, 9, 15),
        courierType: CourierType.standard,
      ),
      Order(
        id: '475',
        status: OrderStatus.delivered,
        deliveryDate: DateTime(2024, 1, 17, 9, 15),
        courierType: CourierType.express,
      ),
      Order(
        id: '267',
        status: OrderStatus.sending,
        deliveryDate: DateTime(2024, 1, 18, 9, 15),
        courierType: CourierType.overnight,
      ),
    ];
  }
}

// Enum ສຳລັບສະຖານະຄຳສັ່ງ
enum OrderStatus {
  pending,
  sending,
  delivered,
  rejected,
  cancelled;

  // ປ່ຽນຈາກ String ເປັນ Enum
  static OrderStatus fromString(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return OrderStatus.pending;
      case 'sending':
        return OrderStatus.sending;
      case 'delivered':
        return OrderStatus.delivered;
      case 'rejected':
        return OrderStatus.rejected;
      case 'cancelled':
        return OrderStatus.cancelled;
      default:
        return OrderStatus.pending;
    }
  }

  // ປ່ຽນ Enum ເປັນ String
  String get stringValue {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.sending:
        return 'Sending';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.rejected:
        return 'Rejected';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  // ໄດ້ສີຕາມສະຖານະ
  Color get color {
    switch (this) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.sending:
        return Colors.blue;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.rejected:
        return Colors.red;
      case OrderStatus.cancelled:
        return Colors.grey;
    }
  }

  // ໄດ້ໄອຄອນຕາມສະຖານະ
  IconData get icon {
    switch (this) {
      case OrderStatus.pending:
        return Icons.pending_actions;
      case OrderStatus.sending:
        return Icons.local_shipping;
      case OrderStatus.delivered:
        return Icons.check_circle;
      case OrderStatus.rejected:
        return Icons.cancel;
      case OrderStatus.cancelled:
        return Icons.remove_circle;
    }
  }
}

// Enum ສຳລັບປະເພດຜູ້ຂົນສົ່ງ
enum CourierType {
  standard,
  express,
  overnight,
  sameDay;

  // ປ່ຽນຈາກ String ເປັນ Enum
  static CourierType fromString(String type) {
    switch (type.toLowerCase()) {
      case 'standard':
        return CourierType.standard;
      case 'express':
        return CourierType.express;
      case 'overnight':
        return CourierType.overnight;
      case 'sameday':
      case 'same day':
        return CourierType.sameDay;
      default:
        return CourierType.standard;
    }
  }

  // ປ່ຽນ Enum ເປັນ String
  String get stringValue {
    switch (this) {
      case CourierType.standard:
        return 'Standard';
      case CourierType.express:
        return 'Express';
      case CourierType.overnight:
        return 'Overnight';
      case CourierType.sameDay:
        return 'Same Day';
    }
  }

  // ໄດ້ຄ່າໃຊ້ຈ່າຍເພີ່ມ (ຕົວຢ່າງ)
  double get additionalCost {
    switch (this) {
      case CourierType.standard:
        return 0;
      case CourierType.express:
        return 5.99;
      case CourierType.overnight:
        return 9.99;
      case CourierType.sameDay:
        return 14.99;
    }
  }

  // ຈຳນວນມື້ທີ່ຄາດວ່າຈະໄດ້ຮັບ
  int get estimatedDays {
    switch (this) {
      case CourierType.standard:
        return 5;
      case CourierType.express:
        return 3;
      case CourierType.overnight:
        return 1;
      case CourierType.sameDay:
        return 0;
    }
  }
}
