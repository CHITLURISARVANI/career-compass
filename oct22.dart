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
//forms demonistration
  context.push('/FormsDemonistation');
//context.push('/profileScreen',extra: userName);
print('this is returned $userName');
},
),
);
}
}























import 'package:flutter/material.dart';
import 'package:projects/validators.dart';
class BasicTextFieldDemo extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('TextField Example')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: 'Enter your name',
            border: OutlineInputBorder(),

          ),
          keyboardType: TextInputType.name,
          onChanged: (value) {
            print('Typed: $value');
          },
          onSubmitted: (value) {
            print('Submitted: $value');
          },
        ),
      ),
    );
  }
}
class ControllerExample extends StatefulWidget {
  @override
  State<ControllerExample> createState() => _ControllerExampleState();
}
class _ControllerExampleState extends State<ControllerExample> {
  final TextEditingController _nameController =
  TextEditingController();
  @override
  void dispose() {
    _nameController.dispose(); // Always dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Controller Example')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Enter your email address',
                prefixIcon: Icon(Icons.email),
                suffixIcon: Icon(Icons.check_circle_outline),
                border: OutlineInputBorder(borderRadius:
                BorderRadius.circular(12)),

              ),
            ),
            ElevatedButton(
              onPressed: () {
                print('User entered: ${_nameController.text}');
                _nameController.clear();
              },
              child: Text('Print Value'),
            ),
          ],
        ),
      ),
    );
  }
}
class FocusExample extends StatefulWidget {
  @override
  State<FocusExample> createState() => _FocusExampleState();
}
class _FocusExampleState extends State<FocusExample> {
  final FocusNode _firstFocus = FocusNode();
  final FocusNode _secondFocus = FocusNode();
  @override
  void initState(){
    super.initState();
  }
  @override
  void didchangeDependencies(){
    FocusScope.of(context).requestFocus(_secondFocus);
    super.didChangeDependencies();
  }
  @override
  void dispose() {
    _firstFocus.dispose();
    _secondFocus.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    FocusScope.of(context).requestFocus(_secondFocus);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              focusNode: _firstFocus,
              decoration: InputDecoration(labelText: 'First Name'),
              textInputAction: TextInputAction.next,
              //onEditingComplete: () =>
              onSubmitted: (value) =>
                  FocusScope.of(context).requestFocus(_secondFocus),
            ),

            TextField(
              focusNode: _secondFocus,
              decoration: InputDecoration(labelText: 'Last Name'),
              onSubmitted: (value) =>
                  FocusScope.of(context).requestFocus(_firstFocus),
            ),
          ],
        ),
      ),
    );
  }
}
class FormExample extends StatefulWidget {
  @override
  State<FormExample> createState() => _FormExampleState();
}
class _FormExampleState extends State<FormExample> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Example')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Email'),
                validator:(value){
                  validators.validateEmail(value);
                },
                // validator: (value) {
                //   if (value == null || value.isEmpty)
                //     return 'Please enter your email';
                //
                //   if (!value.contains('@')) return 'Invalid email';
                //   return null;
                // },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Password'),
                validator:(value){
                  validators.validatePassword(value);
                },
                // validator: (value) {
                //   if (value == null || value.isEmpty)
                //     return 'Please enter Password';
                //
                //   if (value.length<8) return 'Invalid password';
                //   return null;
                // },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Form submitted!')),
                    );
                  }
                },
                child: Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class LiveCharacterCount extends StatefulWidget {
  @override
  State<LiveCharacterCount> createState() =>
      _LiveCharacterCountState();
}
class _LiveCharacterCountState extends State<LiveCharacterCount> {
  String _text = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Live Character Count')),
        body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
                children: [
                TextField(
                onChanged: (value) => setState(() => _text = value),
    decoration: InputDecoration(labelText: 'Type something'),
    ),
    SizedBox(height: 10),
    Text('Characters: ${_text.length}'),
    ],
    ),
    ),
    );
  }
}
class CustomCheckboxFormField extends FormField<bool> {
  CustomCheckboxFormField({
    required String label,
    required FormFieldSetter<bool> onSaved,
    required FormFieldValidator<bool>? validator,
    bool initialValue = false,
  }) : super(

    onSaved: onSaved,
    validator: validator,
    initialValue: initialValue,
    builder: (state) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [
            Checkbox(
              value: state.value,
              onChanged: (val) {
                state.didChange(val);
              },
            ),
            Text(label),
          ],
        ),
        if (state.hasError)
          Text(
            state.errorText!,
            style: TextStyle(color: Colors.red),
          ),
      ],
    ),
  );

}



















class validators{
static validateEmail (value) {
  if (value == null || value.isEmpty)
    return 'Please enter your email';

  if (!value.contains('@')) return 'Invalid email';
  return null;
}

static validatePassword (value) {
  if (value == null || value.isEmpty)
    return 'Please enter Password';

  if (value.length < 8) return 'Invalid password';
  return null;
}
}