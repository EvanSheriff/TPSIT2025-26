import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'model.dart';

class DatabaseHelper {
  static Database? _db;

  static Future<Database> init() async {
    return _open();
  }

  static Future<Database> _open() async {
    if (_db != null) return _db!;

    String path = join(await getDatabasesPath(), 'todo_cards.db');

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );

    return _db!;
  }

  static Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cards (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        position INTEGER NOT NULL
      );
    ''');

    await db.execute('''
      CREATE TABLE todos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        card_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        is_done INTEGER NOT NULL DEFAULT 0,
        position INTEGER NOT NULL,
        FOREIGN KEY (card_id) REFERENCES cards(id) ON DELETE CASCADE
      );
    ''');
  }

  static Future<List<TodoCardModel>> getCards() async {
    final db = await _open();

    final cardMaps =
        await db.query('cards', orderBy: 'position ASC');

    final todosMaps =
        await db.query('todos', orderBy: 'position ASC');

    Map<int, List<Todo>> grouped = {};

    for (var t in todosMaps) {
      final todo = Todo.fromMap(t);
      grouped.putIfAbsent(t['card_id'], () => []).add(todo);
    }

    List<TodoCardModel> cards = [];

    for (var map in cardMaps) {
      var card = TodoCardModel.fromMap(map);
      card.todos = grouped[card.id] ?? [];
      cards.add(card);
    }

    return cards;
  }

  static Future<int> insertCard(TodoCardModel card, int position) async {
    final db = await _open();
    return await db.insert('cards', card.toMap(position));
  }

  static Future<void> deleteCard(TodoCardModel card) async {
    final db = await _open();
    await db.delete('cards', where: 'id = ?', whereArgs: [card.id]);
  }

  static Future<int> insertTodo(Todo todo, int cardId, int position) async {
    final db = await _open();
    return await db.insert('todos', todo.toMap(cardId, position));
  }

  static Future<void> updateTodo(Todo todo, int cardId, int position) async {
    final db = await _open();
    await db.update(
      'todos',
      todo.toMap(cardId, position),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  static Future<void> deleteTodo(Todo todo) async {
    final db = await _open();
    await db.delete('todos', where: 'id = ?', whereArgs: [todo.id]);
  }
}