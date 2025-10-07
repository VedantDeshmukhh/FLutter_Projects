 import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
 import 'package:fire/uihelper.dart';

class Forgotpassword extends StatefulWidget {
   const Forgotpassword({super.key});

   @override
   State<Forgotpassword> createState() => _ForgotpasswordState();
 }

 class _ForgotpasswordState extends State<Forgotpassword> {
   @override
   TextEditingController EmailController = TextEditingController();
   TextEditingController PasswordControler = TextEditingController();
   // NOTE
   forgotpassword(String email)async{
     if(email == ""){
     UiHelper.CustomAlertBox(context, "Enter an Email First To Reset Password");
   }
     else {
       FirebaseAuth.instance.sendPasswordResetEmail(email: email);
     }
   }

   Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(
         title: Text("Forgot Password"),
         centerTitle: true,
         backgroundColor: Colors.purple,
       ),
       body: Center(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             UiHelper.CustomTextField(EmailController, "Email",Icons.email_outlined, false),
             SizedBox(height: 1,),
             UiHelper.CustomButton((){
               forgotpassword(EmailController.text.toString());
             }, "Reset Password")
           ],
         ),
       ),
     );
   }
 }
