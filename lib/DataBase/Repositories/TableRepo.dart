import 'package:sqlite3/sqlite3.dart';
import 'package:dart_bd/DataBase/Models/Table.dart' as model;

class TableRepo {
  final Database _sqlite;

  TableRepo(this._sqlite);

  model.Table? getByID(int id) {
    final res = _sqlite.select('SELECT * FROM [Tables] WHERE table_ID = ?;', [id]);
    if (res.isEmpty) return null;
    return model.Table.fromMap(res.first);
  }

  void insert(model.Table t) {
    final data = t.toMap();
    _sqlite.execute(
      'INSERT INTO [Tables] (table_ID, pay, area, personCount) VALUES (?, ?, ?, ?);', 
      [data['id'], data['pay'], data['area'] ?? 'Main', data['person_count']]
    );
  }

  void update(model.Table t) {
    final data = t.toMap();
    _sqlite.execute(
      'UPDATE [Tables] SET pay = ?, area = ?, personCount = ? WHERE table_ID = ?;', 
      [data['pay'], data['area'] ?? 'Main', data['person_count'], data['id']]
    );
  }

  void delete(int id) {
    _sqlite.execute('DELETE FROM [Tables] WHERE table_ID = ?;', [id]);
  }
}
