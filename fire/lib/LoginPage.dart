import 'package:fire/forgotPassword.dart';
import 'package:fire/uihelper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'HomePage.dart';
import 'SignUp.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController EmailController = TextEditingController();

  TextEditingController PasswordController = TextEditingController();

  login(String email, String password) async {
    if (email == "" && password == "") {
      return UiHelper.CustomAlertBox(context, "Enter Required Fields");
    }
    else {
      UserCredential? userCredential;
      try {
        userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: email, password: password).then((onValue){
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => HomePage(title: "Login",),));
            });

      }
      on FirebaseAuthException catch (ex) {
        UiHelper.CustomAlertBox(context, ex.code.toString());
      }
    }
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text("Login Page",style: TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.bold,

      ),),
      centerTitle: true,
      backgroundColor: Colors.purple,
    ),body: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      UiHelper.CustomTextField(EmailController,"Email",Icons.email,false),
      UiHelper.CustomTextField(PasswordController, "Password", Icons.remove_red_eye_outlined,true),
      UiHelper.CustomButton((){
        login(EmailController.text.toString(),PasswordController.text.toString());
      },"Login"),  // HEREEEEE
      SizedBox(height: 0),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(" Create new Account?",style: TextStyle(fontSize: 18),),
          TextButton(onPressed: (){
            Navigator.push(context,MaterialPageRoute(builder: (context) => Signup()));
          }, child:Text("Sign Up",style: TextStyle(fontSize: 20,color: Colors.blueAccent,
              fontWeight: FontWeight.bold
          ),)),

        ],
      ),SizedBox(height: 0),
      TextButton(onPressed: (){
        Navigator.push(context,MaterialPageRoute(builder: (context) => Forgotpassword(),));
      }, child: Text("Fogot Password",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold,fontSize:20),))
    ],
  ),
  );
}
}
