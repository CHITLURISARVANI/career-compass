MAIN.DART
import 'package:flutter/material.dart';
import 'package:projects/view_models/login_screen.dart';

void main() {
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





LOGIN_SCREEN.DART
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
              viewModel.isLoggedIn ? Text("${viewModel.currentUser!.userName} has been successfully logged in")
              : Column(
                children: [
                    TextField(
                    controller: viewModel.emailController,
                      decoration: InputDecoration(

                        hintText: "enter your email",
                      ),
                    ),
                    TextField(
                      controller: viewModel.passwordController,
                      decoration: InputDecoration(

                        hintText: "enter your password",
                      ),
                    ),
                    ElevatedButton(onPressed: viewModel.userLogin, child: Text("Login")),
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





LOGIN_SCREEN_VIEW_MODEL.DART
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projects/constants/user_database.dart';
import 'package:projects/view_models/user_model.dart';
import 'package:projects/view_models/user_service.dart';
import 'package:stacked/stacked.dart';

class LoginScreenViewModel extends BaseViewModel {
//all the business logic related to the login screen goes here

BuildContext context;
UserModel? currentUser;

LoginScreenViewModel({required this.context});



TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();

final userService = UserService();
bool get isLoggedIn => currentUser != null;




void userLogin(){
  String email = emailController.text;
  String password = passwordController.text;

  bool notValidPassword = !userService.validatePassword(password: password);

  if(notValidPassword){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Please enter a valid password",style: TextStyle(color: Colors.white),),backgroundColor: Colors.red,)
    );
    return;
  }

  bool userAccountDoesntExist = !userService.checkUserAlreadyHasAccount(userName: email);


  if(userAccountDoesntExist){
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("your account doesnot exist,please create new one",style: TextStyle(color: Colors.white),),backgroundColor: Colors.red,)
    );
    return;
  }
  
  UserModel? dbUser = userService.authenticateTheUser(userName: email, password: password);
  bool wrongCredentials = dbUser == null;
  if(wrongCredentials){
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter a valid credentials",style: TextStyle(color: Colors.white),),backgroundColor: Colors.red,)
    );
    return;
  }

  currentUser = dbUser;
  notifyListeners();

  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("YOU ARE SUCCESSFULLY LOGIN",style: TextStyle(color: Colors.white),),backgroundColor: Colors.green,)
  );
  return;


  }
}




USER_MODEL.DART
class UserModel{
  String userName;
  String password;
  String description;

  UserModel({required this.userName,required this.password,required this.description});


  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
        userName: json['username'],
        password: json['password'],
        description: json['description'],
    );
  }
}



USER_SERVICE.DART
import 'package:projects/constants/user_database.dart';
import 'package:projects/view_models/user_model.dart';

class UserService{
  bool validatePassword({required String password}){
    if(password.length >= 8) return true;
    return false;
  }
  bool checkUserAlreadyHasAccount({required String userName}){
    if(users.contains(userName)){
      return true;
    }
    return false;
  }
 UserModel? authenticateTheUser({required String userName,required String password}){
final dbUser = fetchUserDataFromDatabase(userName: userName);

if(userName == dbUser['username'] && password == dbUser['password']){
  return UserModel.fromJson(dbUser);
}

 return null;
  }

Map<String, dynamic> fetchUserDataFromDatabase({required String userName}){
    //complex logic for now we will be doing dummy data
    return dbUser;

}

}