// import 'package:flutter/material.dart';
// void main() => runApp(const ThemeToggleDemo());
// class ThemeToggleDemo extends StatefulWidget {
//   const ThemeToggleDemo({super.key});
//   @override
//   State<ThemeToggleDemo> createState() => _ThemeToggleDemoState();
// }
// class _ThemeToggleDemoState extends State<ThemeToggleDemo> {
//   bool isDarkMode = false;
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Theme Toggle Demo',
//       theme: ThemeData.light().copyWith(colorScheme: const
//       ColorScheme.light(primary: Colors.blue)),
//       darkTheme: ThemeData.dark().copyWith(colorScheme: const
//       ColorScheme.dark(primary: Colors.blueGrey)),
//       themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
//       home: Scaffold(
//
//         appBar: AppBar(
//           title: const Text('Toggle Theme'),
//           actions: [
//             IconButton(
//               icon: Icon(isDarkMode ? Icons.light_mode :
//
//               Icons.dark_mode),
//
//               onPressed: () {
//                 setState(() {
//                   isDarkMode = !isDarkMode;
//                 });
//               },
//             )
//           ],
//         ),
//         body: const Center(child: Text('Tap icon to toggle theme')),
//       ),
//     );
//   }
// }
import 'package:google_fonts/google_fonts.dart';
import 'package:projects/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart' ;
import 'package:projects/text_field_demo.dart';
final GoRouter router = GoRouter(
  initialLocation: '/homepage',
  routes: [
    GoRoute(
      path: '/homepage',
      builder: (context, state) => const MyHomePage(),
    ),
    GoRoute(
        path: '/FormsDemonistation',
    builder: (context,state) => LiveCharacterCount(),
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
      // title: 'Dark Mode Demo',
      // theme: ThemeData.light().copyWith(
      //   colorScheme: ColorScheme.light(primary: Colors.blue),
      // ),
      // darkTheme: ThemeData.dark().copyWith(
      //   colorScheme: ColorScheme.dark(primary: Colors.blueGrey),
      // ),
      // themeMode: ThemeMode.dark,
      theme: ThemeData(
        textTheme: TextTheme(
          bodyLarge: TextStyle(
            fontFamily: 'Roboto Condensed',
            fontWeight: FontWeight.w900,
          ),
        ),
    //     colorScheme: ColorScheme(brightness: Brightness.light, primary: Colors.blue,
    //         onPrimary: Colors.white, secondary: Colors.red, onSecondary: Colors.purple,
    //         error: Colors.green, onError: Colors.deepPurpleAccent, surface: Colors.white,
    //         onSurface: Colors.yellow)
    //     colorScheme: ColorScheme.fromSeed(
    //        primary: Colors.blue,
    //     seedColor: Colors.blue),
      ),
    //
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
      // body: Center(child: Text('Counter: $_counter', style: TextStyle(
      //   fontFamily: 'Roboto Condensed',
      //   fontWeight: FontWeight.w900,
      // ),)),
      // body: Center(child: Text('Counter: $_counter', style: Theme.of(context).textTheme.bodyLarge
      //
      // ,)),
      body: Center(child: Text('Counter: $_counter', style: GoogleFonts.akatab(
        fontWeight: FontWeight.w900
      )

        ,),),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.secondary,
onPressed: () async{
final String userName = "SARUU";
//forms demonistration
  context.push('/FormsDemonistation');
//context.push('/profileScreen',extra: userName);
print('this is returned $userName');
},
),
);
}
}


























did changes in pubspec.yaml
