import 'package:dart_bd/DataBase/ModelBase.dart';

class ProductOrder with ModelBaseMixin {
  @override
  final int id;
  final int productID;
  int count;

  ProductOrder(this.id, this.productID, this.count);

  factory ProductOrder.fromMap(Map<String, dynamic> map) {
    return ProductOrder(
      map['id'] as int,
      map['product_id'] as int,
      map['count'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_id': productID,
      'count': count,
    };
  }
}
