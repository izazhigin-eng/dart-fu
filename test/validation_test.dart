import 'package:test/test.dart';
import 'package:dart_bd/DataBase/Models/User.dart';

void main() {
  group('test valif reflection.', () {
    
    test('current user test', () {
      final user = User(1, 1, 'wyuiyiuuiyuy', 'qweeeerr@qwerrr.com');
    });

    test('failed user test', () {
      expect(
        () => User(2, 10, 'WW', 'qwer@wqerw.com'),
        throwsA(isA<FormatException>()),
      );
    });
    test('failed user test', () {
      expect(
        () => User(2, null, 'WWWWWWWW', 'qwer@wqerw.com'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}