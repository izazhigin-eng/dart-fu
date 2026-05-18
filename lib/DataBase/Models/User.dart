import 'package:dart_bd/DataBase/ModelBase.dart';
import 'package:dart_bd/DataBase/Models/Validation/MinLenght.dart';
import 'package:dart_bd/DataBase/Models/Validation/notNull.dart';

class User with ModelBaseMixin {
  @override
  final int id;
  @notNull
  final int? roleID;
  @MinLength(5)
  String name;
  String email;

  User(this.id, this.roleID, this.name, this.email) {
    this.validate();
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      map['id'] as int,
      map['role_id'] as int,
      map['name'] as String,
      map['email'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'role_id': roleID,
      'name': name,
      'email': email,
    };
  }
}
