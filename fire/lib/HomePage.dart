import 'package:fire/LoginPage.dart';
import 'package:fire/uihelper.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required String title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body:Center(child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Hello",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color: Colors.white),),
          Text("World",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue,fontSize: 80),),
          ],
      ),),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage(),));
      },backgroundColor: Colors.blue,child: Icon(Icons.outgoing_mail),),);


  }
}