class Todo {
  final int? id;
  String title;
  bool isDone;

  Todo({this.id, required this.title, this.isDone = false});

  Map<String, dynamic> toMap(int cardId, int position) {
    return {
      'id': id,
      'card_id': cardId,
      'title': title,
      'is_done': isDone ? 1 : 0,
      'position': position,
    };
  }

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      title: map['title'],
      isDone: map['is_done'] == 1,
    );
  }
}

class TodoCardModel {
  final int? id;
  String title;
  List<Todo> todos;

  TodoCardModel({this.id, required this.title}) : todos = [];

  Map<String, dynamic> toMap(int position) {
    return {
      'id': id,
      'title': title,
      'position': position,
    };
  }

  factory TodoCardModel.fromMap(Map<String, dynamic> map) {
    return TodoCardModel(
      id: map['id'],
      title: map['title'],
    );
  }
}