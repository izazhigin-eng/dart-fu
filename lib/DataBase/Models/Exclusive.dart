import 'dart:ffi';

import 'package:dart_bd/DataBase/ModelBase.dart';

class Exclusive with ModelBaseMixin {
  @override
  final int id;
  final int productID;
  double price;
  int count;

  Exclusive(this.id, this.productID, this.price, this.count);
  factory Exclusive.fromMap(Map<String, dynamic> map) {
    return Exclusive(
      map['id'] as int,
      map['product_id'] as int,
      (map['price'] as num).toDouble(),
      map['count'] as int,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_id': productID,
      'price': price,
      'count': count,
    };
  }
}