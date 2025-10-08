import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vedant/AppBar.dart';
import 'package:vedant/Categories.dart';
import 'package:vedant/PopularItems.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          AppBarWidget(),
          Padding(padding: EdgeInsets.symmetric(
            vertical: 10,
            horizontal:20,
          ),child:Container(
            width:double.infinity,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  spreadRadius: 2,
                  blurRadius:10,
                  offset: Offset(0,5)
                )
              ]
            ),
              child: Padding(padding: EdgeInsets.symmetric(
              horizontal: 10,
            ),
              child: Row(
                children: [
                  Icon(CupertinoIcons.search,color: Colors.red,),
                  Container(
                    height: 50,
                    width: 300,
                    padding: EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: "What would you like to have?",
                        border: InputBorder.none
                      ),
                    ),
                  ),
                  Icon(Icons.filter_list_alt)
                ],
              ),
            ),
          ),
          ),
          Padding(
            padding:  EdgeInsets.only(left: 20,top: 10),
            child: Text("Categories",style: TextStyle(
              fontSize:24,
              fontWeight: FontWeight.bold,

            ),),
          ),
          CategoriesWidget(),
          Padding(padding: EdgeInsets.symmetric(
            horizontal:20,
            vertical: 10
          ),
          child: Text("Popular",style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24
          ),),),
          PopularItemsWidget()
        ],
      ),
    );
  }
}
