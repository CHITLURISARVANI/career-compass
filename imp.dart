ANIMATIONS
import 'package:flutter/material.dart';


class AnimatedOpacityExample extends StatefulWidget {
  @override
  _AnimatedOpacityExampleState createState() =>
      _AnimatedOpacityExampleState();
}
class _AnimatedOpacityExampleState extends
State<AnimatedOpacityExample> {
  bool  _selected = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AnimatedOpacity Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,



            // AnimatedAlign(
            //   alignment: _isLeft ? Alignment.centerLeft : Alignment.centerRight,
            //   duration: const Duration(seconds: 1),
            //   curve: Curves.bounceIn,
            //   child: const FlutterLogo(size: 60),
            // ),
           // child:  AnimatedPadding(
           //    duration: const Duration(seconds: 1),
           //    padding: EdgeInsets.all(_padded ? 50 : 10),
           //    child: const FlutterLogo(size: 80),
           //  ),
            children: [
              Container(
                // color: Colors.blue,
                // width: 500,
                // height: 500,
                // child:  Stack(
                //   children: [
        //
        //             AnimatedPositioned(
        //               duration: const Duration(seconds: 1),
        //               left: _moved ? 200 : 20,
        //               top: _moved ? 300 : 50,
        //               child: const FlutterLogo(size: 80),
        //
        //             ),
        //
        // ],
        //         ),
                child:   AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 500),
                    style: TextStyle(
                      fontSize: _selected ? 40 : 20,
                      color: _selected ? Colors.blue : Colors.black,
                      fontWeight: _selected ? FontWeight.bold : FontWeight.normal,
                    ),
                    child: const Text("Hello Flutter"),
                  )
        //          child:  AnimatedCrossFade(
        //             duration: const Duration(seconds: 1),
        //             firstChild: const Icon(Icons.favorite, color: Colors.red, size:
        //             100),
        //             secondChild: const Icon(Icons.favorite_border, size: 100),
        //             crossFadeState: _liked
        //                 ? CrossFadeState.showFirst
        //                 : CrossFadeState.showSecond,
        //           )
        //          child:  TweenAnimationBuilder<double>(
        //             tween: Tween(begin: 0, end: _expanded ? 200 : 100),
        //             duration: const Duration(seconds: 1),
        //             builder: (context, value, child) {
        //               return Container(
        //                 width: value,
        //                 height: value,
        //                 color: Colors.purple,
        //               );
        //             },
        //           )
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _selected = !_selected;
                });
              },
              child: const Text("Toggle Visibility"),
            )
          ],
        ),
      ),
    );
  }
}



AUTHENTICATION
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
 class AuthenticationService{
  static Future<UserCredential?> signInWithGoogle() async {
       try {
         final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
         final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;

         final credential = GoogleAuthProvider.credential(
           accessToken: googleAuth?.accessToken,
           idToken: googleAuth?.idToken,

         );


         print("✅ Google Sign-In Successful");
         final appcredential = await FirebaseAuth.instance.signInWithCredential(credential);
         return appcredential;
       } catch (e) {
         print("❌ Google Sign-In Failed: $e");
       }
     }
   static Future<UserCredential?> signUpWithEmail(String email, String password) async {
    try {
     final credential  = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,

      );
      print("✅ User created successfully");
      return credential;

    } catch (e) {
      print("❌ Sign up failed: $e");
    }
  }
   static Future<UserCredential?> loginWithEmail(String email, String password) async {
     try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
         email: email,
         password: password,
       );
       print("✅ Logged in successfully");
       return credential;
     } catch (e) {
       print("❌ Login failed: $e");
     }
   }

   static Future<void> logoutWithEmail() async{
     await FirebaseAuth.instance.signOut();
     print("Logged out successfully");

   }
}
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';
//
// class AuthenticationService {
//
//   Future<void> signInWithGoogle() async {
//     try {
//       final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
//
//       if (googleUser == null) {
//         print("❌ Google Sign-In cancelled");
//         return;
//       }
//
//       final GoogleSignInAuthentication googleAuth =
//       await googleUser.authentication;
//
//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );
//
//       await FirebaseAuth.instance.signInWithCredential(credential);
//       print("✅ Google Sign-In Successful");
//
//     } catch (e) {
//       print("❌ Google Sign-In Failed: $e");
//     }
//   }
//
//   static Future<UserCredential?> signUpWithEmail(
//       String email, String password) async {
//     try {
//       final credential =
//       await FirebaseAuth.instance.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       print("✅ User created successfully");
//       return credential;
//
//     } catch (e) {
//       print("❌ Sign up failed: $e");
//       return null;
//     }
//   }
//
//   static Future<UserCredential?> loginWithEmail(
//       String email, String password) async {
//     try {
//       final credential =
//       await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       print("✅ Logged in successfully");
//       return credential;
//
//     } catch (e) {
//       print("❌ Login failed: $e");
//       return null;
//     }
//   }
//
//   static Future<void> logoutWithEmail() async {
//     await FirebaseAuth.instance.signOut();
//     print("Logged out successfully");
//   }
// }




FIBASEBASE_OPTIONS
// File generated by FlutterFire CLI.
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDOpZlzmnjn8-Lu3TBrGwLhBkVzQY0EXQI',
    appId: '1:183010232450:web:0bdd329aaaddf65d6c8c9b',
    messagingSenderId: '183010232450',
    projectId: 'firstprojectexample-b262a',
    authDomain: 'firstprojectexample-b262a.firebaseapp.com',
    storageBucket: 'firstprojectexample-b262a.firebasestorage.app',
    measurementId: 'G-M0PJKMKM3B',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD_MSVGlsGsqEZUK5thuWxmTYZR6RwBN6w',
    appId: '1:183010232450:android:7105d5e42455e62b6c8c9b',
    messagingSenderId: '183010232450',
    projectId: 'firstprojectexample-b262a',
    storageBucket: 'firstprojectexample-b262a.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC-cR0_gnkBGeF98EJ4XSjWMsB1CfyXLQw',
    appId: '1:183010232450:ios:49f78b6f29ea10046c8c9b',
    messagingSenderId: '183010232450',
    projectId: 'firstprojectexample-b262a',
    storageBucket: 'firstprojectexample-b262a.firebasestorage.app',
    iosBundleId: 'com.example.gulabJamun',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyC-cR0_gnkBGeF98EJ4XSjWMsB1CfyXLQw',
    appId: '1:183010232450:ios:49f78b6f29ea10046c8c9b',
    messagingSenderId: '183010232450',
    projectId: 'firstprojectexample-b262a',
    storageBucket: 'firstprojectexample-b262a.firebasestorage.app',
    iosBundleId: 'com.example.gulabJamun',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDOpZlzmnjn8-Lu3TBrGwLhBkVzQY0EXQI',
    appId: '1:183010232450:web:10a886ec16be211b6c8c9b',
    messagingSenderId: '183010232450',
    projectId: 'firstprojectexample-b262a',
    authDomain: 'firstprojectexample-b262a.firebaseapp.com',
    storageBucket: 'firstprojectexample-b262a.firebasestorage.app',
    measurementId: 'G-FB8PW45G0K',
  );
}





HIVE_SERVICE
//import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
//
// class HiveService{
//
// }

// void main() async {
//
//
// }



HIVE_USERMODEL
import 'package:hive/hive.dart';
part 'hive_usermodel.g.dart';
@HiveType(typeId: 1)
class Users11 extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String email;
  Users11({required this.id, required this.name, required this.email});
}








HIVE_UDERMODEL.G.DART
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_usermodel.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<Users11> {
  @override
  final int typeId = 1;

  @override
  Users11 read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Users11(
      id: fields[0] as String,
      name: fields[1] as String,
      email: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Users11 obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}



LOGIN_SCREEN
import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter/material.dart';

import 'login_screen_view_model.dart';


class LoginScreen extends StackedView<LoginScreenViewModel> {
  const LoginScreen({super.key});

  @override
  Widget builder(BuildContext context, LoginScreenViewModel viewModel,Widget? child) {

    return  Scaffold(
      appBar: AppBar(title: Text("Login Screen"),),
      body:
      Center(
        child: Column(
            children: [
              viewModel.isLogggedIn ?
                  Column(
                    children: [
                      Text("${viewModel.currentUser?.email} has been successfully logged in"),
                      ElevatedButton(onPressed: viewModel.userLogout, child: Text("Logout"))

                    ])
                  : Column(
                children: [
                  // TextField(
                  //   controller: viewModel.emailController,
                  //   decoration: InputDecoration(
                  //
                  //     hintText: "enter your email",
                  //   ),
                  // ),
                  // TextField(
                  //   controller: viewModel.passwordController,
                  //   decoration: InputDecoration(
                  //
                  //     hintText: "enter your password",
                  //   ),
                  // ),
                  ElevatedButton(onPressed: viewModel.userLogin, child: Text("Login with google")),
                ],
              ),
            ]
        ),
      ),
    );

  }
  @override
  LoginScreenViewModel viewModelBuilder(BuildContext context){
    return LoginScreenViewModel(context: context);
  }
}



LOGIN_SCREEN_VIEW_MODEL


import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gulab_jamun/authentication.dart';
import 'package:gulab_jamun/user_class.dart';
import 'package:gulab_jamun/user_service.dart';
import 'package:stacked/stacked.dart';

class LoginScreenViewModel extends BaseViewModel {
  //all the business logic related to login screen goes here only!!!

  BuildContext context;
  User? currentUser;

  LoginScreenViewModel({required this.context});


  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final userService = UserService();

  bool get isLogggedIn => currentUser != null;


  Future<void> userLogout() async {
    currentUser = null;
    notifyListeners();
  }

  Future<void> userLogin() async {
    String email = emailController.text;
    String password = passwordController.text;
//final UserCredential? credential = await AuthenticationService.signUpWithEmail(email,password);
    // final UserCredential? credential = await AuthenticationService.loginWithEmail(email,password);
    final UserCredential? credential = await AuthenticationService.signInWithGoogle();

// bool notValid = !userService.validatePassword(password:password);
// if (notValid){
//  ScaffoldMessenger.of(context).showSnackBar(
//    SnackBar(content: Text("password corrrect ga enter chey raa puka",style: TextStyle(color: Colors.white),),backgroundColor: Colors.red,)
//  );
//  return;
// }
//
// bool userAccountNot = !userService.checkIfUserAlreadyHasAccount(userName: email);
// if(userAccountNot){
//   ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Account ledu raa LAbbe!",style: TextStyle(color: Colors.white),),backgroundColor: Colors.red,)
//   );
//   return;
// }
//   UserModel? dbUser = userService.authenticateUser(userName: email, password: password);
//   bool wrongCredentials = (dbUser ==null);
// if(wrongCredentials){
//   ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("correct details add chey lekapote dengey!!",style: TextStyle(color: Colors.white),),backgroundColor: Colors.red,)
//   );
//   return;
// }
    currentUser = credential?.user;
    notifyListeners();

ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("Saadhinchav poo login ayyavv sakkaga",style: TextStyle(color: Colors.white),),backgroundColor: Colors.green,)
);
return;
}

  }



MAIN
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:gulab_jamun/animations.dart';
import 'package:gulab_jamun/firebase_options.dart';
import 'package:gulab_jamun/hive_usermodel.dart';
import 'package:gulab_jamun/login_screen.dart';
import 'package:gulab_jamun/post_model.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';


void main() async {
  final simpleBoxName = "simple_box";
  final hiveUserModelBoxName = "hive_user_modal_box";
  final postBoxName = "post_box";
  print("Hive exampleeeeeeeeeee");
  print("");
  print("");




  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print("Success to initialize firebase");
  }catch(e){
    print("failed to initialize firebase");

  }
  await Hive.initFlutter();
  Hive.registerAdapter(UserAdapter());



  final simpleBox = await Hive.openBox(simpleBoxName);
  final hiveUserModalBox = await Hive.openBox<Users11>(hiveUserModelBoxName);
final postBox= await Hive.openBox(postBoxName);
  final Users11 user1 = Users11(
    id: '1',
    name: 'saaru',
    email: 'sarvani@gmail.com',

  );
    final Post postModel = Post(id: 1, title: "simple title", body: "simple post");



  await simpleBox.put("id",1);

  await hiveUserModalBox.put(user1.id, user1);
try{
  await postBox.put(postModel.id, postModel);
}catch(e){
  print("hive doesnot recognize post model");
}
  //await postBox.put(postModel.id, postModel);
  await simpleBox.put("id",100);

  final result = await simpleBox.get("id");
  final hiveusermodalresult = await hiveUserModalBox.get(user1.id);
  print(result);
  print(hiveusermodalresult!.email);


  await simpleBox.delete("id");
  print("successfully deleted");
 print(simpleBox.isEmpty);
  print("hive example........");
  print("");
  print("");
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){

    return MaterialApp(
      home: LoginScreen(),
    );
  }
}


POST_MODEL

class Post {
  final int id;
  final String title;
  final String body;

  Post({
    required this.id,
    required this.title,
    required this.body,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }


  @override
  String toString() {
    return "Post(id: $id, title: $title, body: $body)";
  }
}



POST_SERVICE
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:gulab_jamun/post_model.dart';
import 'package:http/http.dart'as http;
class PostService {

  final List<Post> posts = [];

Future<void> fetchPosts() async {
  final url = Uri.parse('http://jsonplaceholder.typicode.com/posts');
  try {
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      //print('type is ${data.runtimeType}');
      for(var jsonData in data) {
        print(jsonData);
        final post = Post.fromJson(jsonData);
        print(post.toString());
        posts.add(post);
        print(" ");
      }

    } else {
      print('Failed: ${response.statusCode}');
    }
  } catch (e) {
    print('Error: $e');
  }
}

Future<void> fetchPostsWithDio() async {
  try {
    final response = await Dio().get('http://jsonplaceholder.typicode.com/posts');
    print('Fetched ${response.data} posts');
  } on DioException catch (e) {
    print('Dio error: ${e.message}');
  }
}
//by dio (createpost)
  Future<void> createPost() async {
    try {
      final response = await Dio().post(
        'http://jsonplaceholder.typicode.com/posts',
        data: {
          'title': 'Hello Flutter',
          'body': 'This post was created using Dio!',
          'userId': 1,
        },
      );
      print('Created Post: ${response.statusCode}');
      print('Response: ${response.data}');
      final post = Post.fromJson(response.data);
      print('after paring');
      print(post);

    } on DioException catch (e) {
      print('Error: ${e.message}');
    }
  }

  Future<void> createPostbyHttp() async {
    final response = await http.post(

      Uri.parse('http://jsonplaceholder.typicode.com/posts'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': 'Hello HTTP',
        'body': 'Posting data with HTTP package',
        'userId': 1,
      }),
    );
    print(response.statusCode);
    print(response.body);
  }
}
void main(){
  final postService = PostService();
 // postService.createPost();
  //postService.fetchPostsWithDio();
  //postService.fetchPosts();
  postService.createPostbyHttp();
}


SERVER
List<String> users = [
  "sahilshaik@gmail.com"
];

Map<String, dynamic> dbUser = {
  "username": "sahilshaik@gmail.com",
  "password": "password",
  "description": "software engineer",

};



USER_CLASS
List<String> users = [
  "sahilshaik@gmail.com"
];

Map<String, dynamic> dbUser = {
  "username": "sahilshaik@gmail.com",
  "password": "password",
  "description": "software engineer",

};


USER_SERVICE
import 'package:gulab_jamun/server.dart';
import 'package:gulab_jamun/user_class.dart';

class UserService {
  bool validatePassword({required String password}) {
    if (password.length >= 8) return true;
    return false;
  }

  bool checkIfUserAlreadyHasAccount({required String userName}) {
    if (users.contains(userName)) {
      return true;
    }
    return false;
  }
  UserModel? authenticateUser({required String userName, required String password}){
    final dbUser = fetchUserDataFromDB(userName: userName);

    if(userName== dbUser['username']&& password==dbUser['password']){
      return UserModel.fromJson(dbUser);
    }
    return null;
  }

Map<String, dynamic> fetchUserDataFromDB({required String userName}){
    //complex logic if we use Firebase
return dbUser;
}



}

