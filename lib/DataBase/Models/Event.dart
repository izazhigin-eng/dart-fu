import 'package:dart_bd/DataBase/ModelBase.dart';

class Event with ModelBaseMixin {
  @override
  final int id;
  String name;
  String description;

  Event(this.id,this.name,this.description);
  factory Event.fromMap(Map<String, dynamic> map) {
    return Event(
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