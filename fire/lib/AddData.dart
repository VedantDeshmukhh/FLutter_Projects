import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Adddata extends StatefulWidget {
  const Adddata({super.key});

  @override
  State<Adddata> createState() => _AdddataState();
}
TextEditingController TittleController = TextEditingController();
TextEditingController DescriptionController = TextEditingController();

addData(String tittle,String desc)async{
  if(tittle=="" || desc == ""){
    log("Enter Required Fields ");
  }
  else {
    FirebaseFirestore.instance.collection("Users").doc(tittle).set({
      "Tittle":tittle,
      "Description":desc
    }).then((value){
      log("Data inserted");
    });
  }
}

class _AdddataState extends State<Adddata> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Data"),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: TextField(
            controller: TittleController,
            decoration: InputDecoration(
              hintText: "Enter Tittle",
              suffixIcon: Icon(Icons.text_fields),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25)
              )
            ),
          ),
        ),
        SizedBox(height: 10,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: TextField(
            controller: DescriptionController,
            decoration: InputDecoration(
                hintText: "Enter Description",
                suffixIcon: Icon(Icons.description_outlined),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25)
                )
            ),
          ),
        ),
        SizedBox(height: 30,),
        ElevatedButton(onPressed: (){
          addData(TittleController.text.toString(), DescriptionController.text.toString());
        }, child: Text("Save Data"))
      ],),
    );
  }
}
