import 'package:dart_bd/DataBase/ModelBase.dart';

class Table with ModelBaseMixin {
  @override
  final int id;
  int personCount;
  double pay;

  Table(this.id, this.pay, this.personCount);

  factory Table.fromMap(Map<String, dynamic> map) {
    return Table(
      map['id'] as int,
      (map['pay'] as num).toDouble(),
      map['person_count'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'pay': pay,
      'person_count': personCount,
    };
  }
}
