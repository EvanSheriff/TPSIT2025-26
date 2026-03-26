import 'package:flutter/material.dart';
import 'model.dart';

class TodoCardWidget extends StatefulWidget {
  final TodoCardModel card;
  final int cardIndex;
  final void Function(int, String) onAddTodo;
  final void Function(int, int) onToggleTodo;

  const TodoCardWidget({
    super.key,
    required this.card,
    required this.cardIndex,
    required this.onAddTodo,
    required this.onToggleTodo,
  });

  @override
  State<TodoCardWidget> createState() => _TodoCardWidgetState();
}

class _TodoCardWidgetState extends State<TodoCardWidget> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              widget.card.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Expanded(
              child: ListView(
                children: widget.card.todos.asMap().entries.map((entry) {
                  final i = entry.key;
                  final todo = entry.value;

                  return CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    value: todo.isDone,
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        decoration: todo.isDone
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    onChanged: (_) =>
                        widget.onToggleTodo(widget.cardIndex, i),
                  );
                }).toList(),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Nuovo todo",
                      isDense: true,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    if (controller.text.trim().isEmpty) return;
                    widget.onAddTodo(
                        widget.cardIndex, controller.text.trim());
                    controller.clear();
                  },
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}