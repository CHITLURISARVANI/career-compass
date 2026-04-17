import 'package:projects/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart' ;
final GoRouter router = GoRouter(
  initialLocation: '/homepage',
  routes: [
    GoRoute(
      path: '/homepage',
      builder: (context, state) => const MyHomePage(),
    ),
    GoRoute(
      path: '/profileScreen',
      builder: (context, state) {
        final String userName = state.extra as String;
        return ProfileScreen(name: userName,);
},
    ),


  ],
);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 1;

  void _incrementCounter() {
    setState(() {
      _counter *= 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(child: Text('Counter: $_counter')),
      floatingActionButton: FloatingActionButton(
onPressed: () async{
final String userName = "SARUU";
context.push('/profileScreen',extra: userName);
print('this is returned $userName');
},
),
);
}
}




















import 'package:flutter/material.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key,required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile'),),
      body: Center(child: TextButton(onPressed: (){
        final String returnName = 'sarvani';
        Navigator.pop(context,returnName);
      },child: Text("click here to go back ,hi $name"),
      ),
      ),
    );
  }
}
