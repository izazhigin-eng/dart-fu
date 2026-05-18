import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Repositories/CategoryRepo.dart';
import 'package:dart_bd/DataBase/Repositories/EventRepo.dart';
import 'package:dart_bd/DataBase/Repositories/ExclusiveRepo.dart';
import 'package:dart_bd/DataBase/Repositories/OrderRepo.dart';
import 'package:dart_bd/DataBase/Repositories/ProductOrderRepo.dart';
import 'package:dart_bd/DataBase/Repositories/ProductRepo.dart';
import 'package:dart_bd/DataBase/Repositories/RoleRepo.dart';
import 'package:dart_bd/DataBase/Repositories/TableOrderRepo.dart';
import 'package:dart_bd/DataBase/Repositories/TableRepo.dart';
import 'package:dart_bd/DataBase/Repositories/UserRepo.dart';

class sqlLiteRepo {
  final Database _sqlite;

  late final CategoryRepo Categories;
  late final EventRepo Events;
  late final ExclusiveRepo Exclusives;
  late final OrderRepo Orders;
  late final ProductOrderRepo ProductOrders;
  late final ProductRepo Products;
  late final RoleRepo Roles;
  late final TableOrderRepo TableOrders;
  late final TableRepo Tables;
  late final UserRepo Users;

  sqlLiteRepo() : this._sqlite = sqlite3.open("database.db") {
    __createDB();
    Categories = CategoryRepo(_sqlite);
    Events = EventRepo(_sqlite);
    Exclusives = ExclusiveRepo(_sqlite);
    Orders = OrderRepo(_sqlite);
    ProductOrders = ProductOrderRepo(_sqlite);
    Products = ProductRepo(_sqlite);
    Roles = RoleRepo(_sqlite);
    TableOrders = TableOrderRepo(_sqlite);
    Tables = TableRepo(_sqlite);
    Users = UserRepo(_sqlite);
  }

  void execute(String text) {
    _sqlite.execute(text);
  }

  void close() {
    _sqlite.dispose();
  }
  void __createDB() {
    this.execute("""
     create table if not exists [Role](
      role_ID int primary key  ,
      [name] varchar(10) not null UNIQUE,
      requires int check(requires>=0) not null
    );
     create table if not exists [Users](
      [user_ID] int PRIMARY KEY  ,
      [role] int   REFERENCES [role](role_ID)  not null,
      [name] varchar(10) unique not null,
      email varchar(30) not null unique
    );

     create table if not exists [Events](
      event_ID int Primary key  ,
      [name] varchar(35) not null unique,
      [description] varchar(30)
    );

     create table if not exists [Categories] (
      category_ID int primary key  ,
      [name] varchar(30) not null unique,
      [description] varchar(30)
    );

     create table if not exists Products(
      product_ID int primary key  ,
      [name] varchar(20) unique not null,
      price decimal(10,2) not null check(price>0),
      category_ID int not null   references categories(category_ID) 
    );

     create table if not exists Exclusives(
      event_ID int   References [events](event_ID) on delete cascade,	
      [product_ID] int   REFERENCES [products](product_ID),
      totalPrice decimal(10,2) not null,
      [count] int check([count]>0) not null 
    );
     create table if not exists [Tables](
      table_ID int primary key  ,
      pay decimal(10,2) not null check(pay>0),
      area varchar(10) not null,
      personCount int not null check(personCount>0)
    );
     create table if not exists TableOrders(
      table_ID int  unique not null   references [tables](table_ID) on delete cascade,
      [tableName] varchar(20),
      [user_ID] int not null   references [users]([user_ID]) on delete cascade
    );

     create table if not exists Orders(
      order_ID int PRIMARY KEY  ,
      [user_ID] int   references users([user_ID]) not null,
      totalPrice decimal(10,2) check(totalPrice>0) not null
    );
     create table if not exists ProductOrders(
      order_ID int   references orders(order_ID) not null,
      product_ID int   references [products](product_ID) not null,
      [count] int check([count]>0) not null
    );
    """);
  }
}
