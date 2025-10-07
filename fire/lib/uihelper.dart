import 'package:flutter/material.dart';

class UiHelper{
  static CustomTextField(TextEditingController controller,String Text,IconData iconData,bool toHide){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30,
      vertical: 20),
      child: TextField(
        controller: controller,
        obscureText: toHide,
        decoration: InputDecoration(
          hintText: Text,
          suffixIcon: Icon(iconData,color: Colors.purple,),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25)
          )
        ),

      ),
    );
  }
  static CustomButton(VoidCallback onPressed,String text){
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: SizedBox(height: 50,width:250,child:
        ElevatedButton(onPressed: onPressed,style:ElevatedButton.styleFrom(backgroundColor: Colors.purple), child: Text(text,style: TextStyle(color: Colors.white,
        fontSize:24,
          fontWeight: FontWeight.bold
        ),)),
      ),
    );
  }
  static CustomAlertBox(BuildContext context,String text,) {
    return showDialog(context: context, builder: (BuildContext context) {
      return AlertDialog(
        title: Text(text),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child:Text("Ok",style: TextStyle(fontWeight: FontWeight.bold,
          fontSize: 17,color: Colors.purple
          ),))
        ],
      );
    },
    );
  }
}
