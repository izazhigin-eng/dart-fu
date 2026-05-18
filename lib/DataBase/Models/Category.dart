import 'package:dart_bd/DataBase/ModelBase.dart';
import 'package:dart_bd/DataBase/Models/Validation/notNull.dart';

class Category with ModelBaseMixin {
  @override
  final int id;
  @notNull
  String name;
  String description;

  Category(this.id,this.name,this.description);
  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      map['id'] as int,
      map['name'] as String,
      map['description'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
    };
  }
}