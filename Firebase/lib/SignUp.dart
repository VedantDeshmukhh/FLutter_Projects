import 'package:fire/HomePage.dart';
import 'package:fire/main.dart';
import 'package:fire/uihelper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  Signup({super.key});
  @override
  State<Signup> createState() => _SignupState();
}
class _SignupState extends State<Signup> {

  TextEditingController EmailController = TextEditingController();
  TextEditingController PasswordController = TextEditingController();
  @override

  // LOGIC FOR FIREBASE
  signup(String email,String password)async{
    if (email=="" && password==""){
      UiHelper.CustomAlertBox(context, "Enter Required Fields");
    }
    else{
      UserCredential? usercredential;
      try{
        usercredential=await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
          Navigator.push(context, MaterialPageRoute(builder:(context)=>HomePage(title:"HomePage")));
      }
      on FirebaseAuthException catch(ved){
        UiHelper.CustomAlertBox(context,ved.code.toString());
      }
    }
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.purple,
        title: Text("Sign Up",style: TextStyle(color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize:25
        ),),
      ),
      body: Column(children: [
        UiHelper.CustomTextField(EmailController,"Email",Icons.email,false),
        UiHelper.CustomTextField(PasswordController, "Password",Icons.remove_red_eye_outlined, true),
        SizedBox(height: 20,),
        UiHelper.CustomButton((){
          signup(EmailController.text.toString(), PasswordController.text.toString());
        }, "Sign Up")
      ],
        mainAxisAlignment: MainAxisAlignment.center,

      ),
    );
  }
}
