import 'package:flutter/material.dart';

class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection:Axis.horizontal,
      child: Padding(padding: EdgeInsets.symmetric(
        horizontal: 5,
        vertical:1,
      ),child: Row(
        children: [
          Padding(padding: EdgeInsets.symmetric(
            horizontal:5,
          ),child: Container(
            padding: EdgeInsets.all(0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
            ),
            child: Image.asset("Assets/Images/biryani.jpg",
            height:90,
            width: 90,),
          ),),
          Padding(padding: EdgeInsets.symmetric(
            horizontal: 5,
          ),child:Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:BorderRadius.circular(20)
            ),
            child: Image.asset("Assets/Images/chicken.jpg",
            height: 90,
                width: 90),
          ),
          ),
          Padding(padding: EdgeInsets.symmetric(
            horizontal: 5
          ),
          child: Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white
            ),
            child: Image.asset("Assets/Images/fish.jpg",
            height: 90,
            width: 90,),
          ),
          ),
          Padding(padding: EdgeInsets.symmetric(
            horizontal: 5,
          ),child:Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:BorderRadius.circular(20)
            ),
            child: Image.asset("Assets/Images/kabab.jpg",
                height: 90,
                width: 90),
          ),
          ),
          Padding(padding: EdgeInsets.symmetric(
              horizontal: 5
          ),
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white
              ),
              child: Image.asset("Assets/Images/prawns.jpg",
                height: 90,
                width: 90,),
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(
            horizontal: 5,
          ),child:Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:BorderRadius.circular(20)
            ),
            child: Image.asset("Assets/Images/burger.jpg",
                height: 90,
                width: 90),
          ),
          ),
          Padding(padding: EdgeInsets.symmetric(
              horizontal: 5
          ),
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white
              ),
              child: Image.asset("Assets/Images/pizza.jpg",
                height: 90,
                width: 90,),
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(
            horizontal: 5,
          ),child:Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:BorderRadius.circular(20)
            ),
            child: Image.asset("Assets/Images/fries.jpg",
                height: 90,
                width: 90),
          ),
          ),
          Padding(padding: EdgeInsets.symmetric(
              horizontal: 5
          ),
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white
              ),
              child: Image.asset("Assets/Images/donut.jpg",
                height: 90,
                width: 90,),
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(
            horizontal: 5,
          ),child:Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:BorderRadius.circular(20)
            ),
            child: Image.asset("Assets/Images/salad.jpg",
                height: 90,
                width: 90),
          ),
          ),
          Padding(padding: EdgeInsets.symmetric(
              horizontal: 5
          ),
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white
              ),
              child: Image.asset("Assets/Images/samosa.jpg",
                height: 90,
                width: 90,),
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(
            horizontal: 5,
          ),child:Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:BorderRadius.circular(20)
            ),
            child: Image.asset("Assets/Images/waffles.jpg",
                height: 90,
                width: 90),
          ),
          ),
          Padding(padding: EdgeInsets.symmetric(
              horizontal: 5
          ),
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white
              ),
              child: Image.asset("Assets/Images/ice-cream.jpg",
                height: 90,
                width: 90,),
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(
            horizontal: 5,
          ),child:Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:BorderRadius.circular(20)
            ),
            child: Image.asset("Assets/Images/coke.jpg",
                height: 90,
                width: 90),
          ),
          ),
          Padding(padding: EdgeInsets.symmetric(
              horizontal: 5
          ),
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white
              ),
              child: Image.asset("Assets/Images/beer.jpg",
                height: 90,
                width: 90,),
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(
            horizontal: 5,
          ),child:Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:BorderRadius.circular(20)
            ),
            child: Image.asset("Assets/Images/rumm.jpg",
                height: 90,
                width: 90),
          ),
          ),
        ],
      ),),
    );
  }
}
