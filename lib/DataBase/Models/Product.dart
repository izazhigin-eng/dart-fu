import 'package:dart_bd/DataBase/ModelBase.dart';

class Product with ModelBaseMixin {
  @override
  final int id;
  final int categoryID;
  String name;
  double price;

  Product(this.id, this.categoryID, this.name, this.price);

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      map['id'] as int,
      map['category_id'] as int,
      map['name'] as String,
      (map['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category_id': categoryID,
      'name': name,
      'price': price,
    };
  }
}
