import 'dart:mirrors';

import 'package:dart_bd/DataBase/Models/Validation/notNull.dart';
import 'package:dart_bd/DataBase/Models/Validation/MinLenght.dart';

abstract class ModelBase {
  int get id;
  String CreateSQLTable();
}

mixin ModelBaseMixin implements ModelBase {
  @override
  String CreateSQLTable() {
    return "";
  }
  void validate() {
    InstanceMirror instanceMirror = reflect(this);
    ClassMirror classMirror = instanceMirror.type;
    String className = MirrorSystem.getName(classMirror.simpleName);

    classMirror.declarations.forEach((symbol, declaration) {
      if (declaration is VariableMirror) {
        final fieldName = MirrorSystem.getName(symbol);
        final fieldValue = instanceMirror.getField(symbol).reflectee;

        for (var meta in declaration.metadata) {
          final annotation = meta.reflectee;

          if (annotation is NotNull) {
            if (fieldValue == null) {
              throw FormatException('[$className]: Поле "$fieldName" не может быть NULL.');
            }
          }

          if (annotation is MinLength) {
            if (fieldValue is String && fieldValue.length < annotation.value) {
              throw FormatException(
                '[$className]: Поле "$fieldName" слишком короткое. '
                'Минимум: ${annotation.value}, у вас: ${fieldValue.length}'
              );
            }
          }
        }
      }
    });
  }
}