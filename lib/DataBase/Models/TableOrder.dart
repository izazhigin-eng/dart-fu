import 'package:dart_bd/DataBase/ModelBase.dart';

class TableOrder with ModelBaseMixin {
  @override
  final int id;
  final int userID;
  String name;
  String area;

  TableOrder(this.id, this.userID, this.name, this.area);

  factory TableOrder.fromMap(Map<String, dynamic> map) {
    return TableOrder(
      map['id'] as int,
      map['user_id'] as int,
      map['name'] as String,
      map['area'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userID,
      'name': name,
      'area': area,
    };
  }
}
