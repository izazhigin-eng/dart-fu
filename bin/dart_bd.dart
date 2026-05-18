import 'dart:io';
import 'package:dart_bd/input.dart';
import 'package:dart_bd/DataBase/SqlLiteRepo.dart';
import 'package:dart_bd/DataBase/Models/User.dart';
import 'package:dart_bd/DataBase/Models/Category.dart';
import 'package:dart_bd/DataBase/Models/Event.dart';
import 'package:dart_bd/DataBase/Models/Exclusive.dart';
import 'package:dart_bd/DataBase/Models/Order.dart';
import 'package:dart_bd/DataBase/Models/Product.dart';
import 'package:dart_bd/DataBase/Models/ProductOrder.dart';
import 'package:dart_bd/DataBase/Models/Role.dart';
import 'package:dart_bd/DataBase/Models/Table.dart' as model;
import 'package:dart_bd/DataBase/Models/TableOrder.dart';

void main() {
  final repo = sqlLiteRepo();

  while (true) {
    print('\n1. User\n2. Category\n3. Event\n4. Exclusive\n5. Order\n6. Product\n7. ProductOrder\n8. Role\n9. Table\n10. TableOrder\n0. Выход');
    stdout.write('Выбор: ');
    final choice = inputStr();

    if (choice == '0') break;

    if (choice == '1') {
      stdout.write('ID: '); final id = inputInt();
      stdout.write('Role ID: '); final rId = inputInt();
      stdout.write('Имя: '); final name = inputStr();
      stdout.write('Email: '); final email = inputStr();
      repo.Users.insert(User(id, rId, name, email));
      print('[Succ] Succses');
    } 
    else if (choice == '2') {
      stdout.write('ID: '); final id = inputInt();
      stdout.write('Название: '); final name = inputStr();
      stdout.write('Описание: '); final desc = inputStr();
      repo.Categories.insert(Category(id, name, desc));
      print('[Succ] Succses');
    }
    else if (choice == '3') {
      stdout.write('ID: '); final id = inputInt();
      stdout.write('Название: '); final name = inputStr();
      stdout.write('Описание: '); final desc = inputStr();
      repo.Events.insert(Event(id, name, desc));
      print('[Succ] Succses');
    }
    else if (choice == '4') {
      stdout.write('ID: '); final id = inputInt();
      stdout.write('Product ID: '); final pId = inputInt();
      stdout.write('Цена: '); final price = inputDouble();
      stdout.write('Количество: '); final count = inputInt();
      repo.Exclusives.insert(Exclusive(id, pId, price, count));
      print('[Succ] Succses');
    }
    else if (choice == '5') {
      stdout.write('ID: '); final id = inputInt();
      stdout.write('User ID: '); final uId = inputInt();
      stdout.write('Итоговая сумма: '); final total = inputDouble();
      repo.Orders.insert(Order(id, uId, total));
      print('[Succ] Succses');
    }
    else if (choice == '6') {
      stdout.write('ID: '); final id = inputInt();
      stdout.write('Category ID: '); final cId = inputInt();
      stdout.write('Название: '); final name = inputStr();
      stdout.write('Цена: '); final price = inputDouble();
      repo.Products.insert(Product(id, cId, name, price));
      print('[Succ] Succses');
    }
    else if (choice == '7') {
      stdout.write('ID: '); final id = inputInt();
      stdout.write('Product ID: '); final pId = inputInt();
      stdout.write('Количество: '); final count = inputInt();
      repo.ProductOrders.insert(ProductOrder(id, pId, count));
      print('[Succ] Succses');
    }
    else if (choice == '8') {
      stdout.writeln("\n1. INSERT\n2.DELETE\n3.UPDATE");
      switch (inputInt()) {
        case 1:
          stdout.write('ID: '); final id = inputInt();
          stdout.write('Название: '); final name = inputStr();
          stdout.write('Права: '); final req = inputInt();
          repo.Roles.insert(Role(id, name, req));
        break;
        case 2:
          stdout.write('ID: '); final id = inputInt();
          repo.Roles.delete(id);
        break;
        case 3:
        stdout.write('ID: '); final id = inputInt();
          stdout.write('Название: '); final name = inputStr();
          stdout.write('Права: '); final req = inputInt();
          repo.Roles.update(new Role(id,name,req));
        break;
      }
      
      
      print('[Succ] Succses');
    }
    else if (choice == '9') {
      stdout.write('ID: '); final id = inputInt();
      stdout.write('Оплата: '); final pay = inputDouble();
      stdout.write('Кол-во человек: '); final count = inputInt();
      repo.Tables.insert(model.Table(id, pay, count));
      print('[Succ] Succses');
    }
    else if (choice == '10') {
      stdout.write('ID: '); final id = inputInt();
      stdout.write('User ID: '); final uId = inputInt();
      stdout.write('Название: '); final name = inputStr();
      stdout.write('Ареа: '); final area = inputStr();
      repo.TableOrders.insert(TableOrder(id, uId, name, area));
      print('[Succ] Succses');
    }
  }

  repo.close();
}
