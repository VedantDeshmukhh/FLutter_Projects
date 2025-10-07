import 'package:flutter/material.dart';

class PopularItemsWidget extends StatelessWidget {
  const PopularItemsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
      child: Row(
        children: [
          Padding(padding: EdgeInsets.symmetric(horizontal: 6),child:
          Container(
            width: 190,
            height: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow:[
                BoxShadow(color: Colors.grey.withOpacity(0.4),
                blurRadius: 5,
                  spreadRadius:4,
                  offset: Offset(0, 3)
                )
              ]
              )
            ),
          ),
        ],
      ),),
    );
  }
}
