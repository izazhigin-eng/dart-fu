import 'package:dart_bd/DataBase/ModelBase.dart';

class Role with ModelBaseMixin {
  @override
  final int id;
  String name;
  int requirements;

  Role(this.id, this.name, this.requirements);

  factory Role.fromMap(Map<String, dynamic> map) {
    return Role(
      map['id'] as int,
      map['name'] as String,
      map['requirements'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'requirements': requirements,
    };
  }
}
