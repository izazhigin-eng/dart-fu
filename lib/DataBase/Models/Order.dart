import 'dart:ffi';

import 'package:dart_bd/DataBase/ModelBase.dart';

class Order with ModelBaseMixin {
  @override
  final int id;
  final int userID;
  double totalPrice;


  Order(this.id, this.userID, this.totalPrice);

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      map['id'] as int,
      map['user_id'] as int,
      (map['total_price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userID,
      'total_price': totalPrice,
    };
  }
}