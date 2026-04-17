PROVIDER:
import 'package:flutter/material.dart';
import 'package:projects/provider.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CounterProvider(),
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Provider Counter')),
        body: const CounterScreen(),
      ),

    );
  }
}
class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>();
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Count: ${counter.count}', style: const

          TextStyle(fontSize: 24)),

          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: counter.increment,
            child: const Text('Increment'),
          ),
        ],
      ),
    );
  }
}





// counter_provider.dart
import 'package:flutter/material.dart';
class CounterProvider extends ChangeNotifier {
  int _count = 0;
  int get count => _count;
  void increment() {
    _count++;
    notifyListeners(); // tells listeners to rebuild
  }
}







RIVERPOD IS NOT THAT MUCH IMPORTANT