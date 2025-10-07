import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding:
    EdgeInsets.symmetric(
        vertical:5,
        horizontal: 15
    ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.grey.withOpacity(0.5),
                  offset: Offset(0,3),
                    blurRadius: 10,
                    spreadRadius: 2
                  )
                ],
                borderRadius: BorderRadius.circular(20)
              ),
              child: Icon(CupertinoIcons.bars),
            ),
          ),
          InkWell(
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.grey.withOpacity(0.5),
                  offset: Offset(0,3),
                    spreadRadius: 3,
                    blurRadius: 10
                  )
                ],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(CupertinoIcons.bell_fill,color: Colors.black,),
            ),
          )
        ],
      ),
    );
  }
}
