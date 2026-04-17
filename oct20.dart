import 'package:flutter/material.dart';
final GlobalKey<ScaffoldState> scaffoldkey = GlobalKey<ScaffoldState>();
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHomePage(),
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
  int _selectedIndex=2;
  List<String> saruu = [
    'i ',
    'name',
    'i wanna  ',
  ];
  void _incrementCounter() {
    setState(() {
      _counter *= 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    // return DefaultTabController(
    //   length: 3,
    //   child: Scaffold(
    //     appBar: AppBar(
    //       leading: IconButton(onPressed: () {}, icon: Icon(Icons.chevron_left),),
    //       title: Text('Tabs Demo'),
    //       bottom: TabBar(
    //         indicatorColor: Colors.white,
    //         tabs: [
    //           Tab(icon: Icon(Icons.home), text: 'Home'),
    //           Tab(icon: Icon(Icons.star), text: 'Favorites'),
    //
    //           Tab(icon: Icon(Icons.person), text: 'Profile'),
    //         ],
    //       ),
    //     ),
    //     body: TabBarView(children: [
    //       Center(child: Text('Home Screen')),
    //       Center(child: Text('Favorites')),
    //       Center(child: Text('Profile')),
    //     ]),
    //   ),
    // );
    return Scaffold(
      key:scaffoldkey,
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text('Saruu'),
              accountEmail: Text('chitlurisarvani@gmail.com'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('assets/profile.png'),
              ),
            ),
            ListTile(leading: Icon(Icons.home), title: Text('Home'), trailing:
              Container(height:30,width: 30,child: Icon(Icons.abc),),),
            ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
            Divider(),
            ListTile(leading: Icon(Icons.logout), title: Text('Logout')),
            ListTile(leading: Card(
              elevation: 4,
              margin: EdgeInsets.all(8),
              child: ListTile(
                leading: Icon(Icons.person),
                title: Text('John Doe'),
                subtitle: Text('Flutter Developer'),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ))
          ],
        ),
      ),
      appBar: AppBar(
        title: Text('Home'),
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            scaffoldkey.currentState?.openDrawer();
          },
        ),
        actions: [
          IconButton(icon: Icon(Icons.search), onPressed: () {}),
          IconButton(icon: Icon(Icons.notifications), onPressed: () {}),
        ],
        backgroundColor: Colors.indigo,
        elevation: 4,
        centerTitle: true,
      ),
      body: Center(child: Text(saruu[_selectedIndex])),
      //floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Message Sent!'),
              duration: Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              action: SnackBarAction(label: 'Undo', onPressed: () {}),
            ),
         );
          showModalBottomSheet(
            context: context,
            builder: (_) => Container(
              padding: EdgeInsets.all(16),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(leading: Icon(Icons.share), title: Text('Share')),
                  ListTile(leading: Icon(Icons.link), title: Text('Copy Link')),
                ],
              ),
            ),
          );
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: Text('Delete Item?'),
              content: Text('Are you sure you want to delete this?'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child:
                Text('Cancel')),
                ElevatedButton(onPressed: () {}, child: Text('Delete')),
              ],
            ),

          );
          
        },
        icon: Icon(Icons.add),
        label: Text('Create'),
      ),


       bottomNavigationBar:  BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          selectedItemColor: Colors.indigo,
          unselectedItemColor: Colors.red,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label:
            'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label:
            'Profile'),
          ],
        ),
    );
  }
}