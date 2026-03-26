import 'package:flutter/material.dart';
import 'model.dart';
import 'helper.dart';

class TodoNotifier extends ChangeNotifier {
  final List<TodoCardModel> _cards = [];

  List<TodoCardModel> get cards => _cards;

  Future<void> loadFromDb() async {
    await DatabaseHelper.init();
    final loaded = await DatabaseHelper.getCards();

    _cards
      ..clear()
      ..addAll(loaded);

    notifyListeners();
  }

  Future<void> addCard(String title) async {
    final card = TodoCardModel(title: title);
    final id = await DatabaseHelper.insertCard(card, _cards.length);

    _cards.add(TodoCardModel(id: id, title: title));
    notifyListeners();
  }

  Future<void> addTodoToCard(int cardIndex, String text) async {
    final card = _cards[cardIndex];

    final todo = Todo(title: text);
    final id = await DatabaseHelper.insertTodo(
        todo, card.id!, card.todos.length);

    card.todos.add(Todo(id: id, title: text));
    notifyListeners();
  }

  Future<void> toggleTodo(int cardIndex, int todoIndex) async {
    final card = _cards[cardIndex];
    final todo = card.todos[todoIndex];

    todo.isDone = !todo.isDone;

    await DatabaseHelper.updateTodo(todo, card.id!, todoIndex);
    notifyListeners();
  }

  Future<void> deleteCard(int index) async {
    final card = _cards[index];
    await DatabaseHelper.deleteCard(card);

    _cards.removeAt(index);
    notifyListeners();
  }

  Future<void> deleteTodo(int cardIndex, int todoIndex) async {
    final card = _cards[cardIndex];
    final todo = card.todos[todoIndex];

    await DatabaseHelper.deleteTodo(todo);
    card.todos.removeAt(todoIndex);

    notifyListeners();
  }
}