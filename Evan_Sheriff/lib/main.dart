import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'notifier.dart';
import 'widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TodoNotifier()..loadFromDb(),
      child: MaterialApp(
        title: 'Todo Cards',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        ),
        home: const MyHomePage(title: 'Todo Cards'),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<TodoNotifier>();

    return Scaffold(
      appBar: AppBar(title: Text(title)),

      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
        ),
        itemCount: notifier.cards.length,
        itemBuilder: (context, index) {
          final card = notifier.cards[index];

          return TodoCardWidget(
            card: card,
            cardIndex: index,
            onAddTodo: notifier.addTodoToCard,
            onToggleTodo: notifier.toggleTodo,
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            notifier.addCard("Card ${notifier.cards.length + 1}"),
        child: const Icon(Icons.add),
      ),
    );
  }
}