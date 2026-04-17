import 'package:flutter/material.dart';
class CounterProvider extends InheritedWidget {
  final int counter;
  final VoidCallback increment;
  const CounterProvider({
    required this.counter,
    required this.increment,
    required super.child,
  });
  static CounterProvider of(BuildContext context) {
    return
      context.dependOnInheritedWidgetOfExactType<CounterProvider>()!;
  }
  @override
  bool updateShouldNotify(CounterProvider oldWidget) {
    return oldWidget.counter != counter;

  }
}
class InheritedExample extends StatefulWidget {
  @override
  _InheritedExampleState createState() => _InheritedExampleState();
}
class _InheritedExampleState extends State<InheritedExample> {
  int counter = 0;
  void _increment() => setState(() => counter++);
  @override
  Widget build(BuildContext context) {
    return CounterProvider(
      counter: counter,
      increment: _increment,
      child: Scaffold(
        appBar: AppBar(title: Text('InheritedWidget Example')),
        body: Center(child: CounterDisplay()),
        floatingActionButton: FloatingActionButton(
          onPressed: _increment,
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
class CounterDisplay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = CounterProvider.of(context);
    return Text('Count: ${provider.counter}');
  }
}