import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'HomePage.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title:"Food App",
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white
      ),
      routes:{
        "/":(context) => HomePage()},
    );
  }
}
