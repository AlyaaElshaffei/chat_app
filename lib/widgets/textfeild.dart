import 'package:chat_app/constants/colors.dart';
import 'package:flutter/material.dart';

class TextFieldCustom extends StatelessWidget {
   TextFieldCustom({super.key, required this.text,required this.onChange, this.op=false});
  String? text;
  Function(String)? onChange;
 bool op ;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText:op ,
      validator: (value) {
        if(value!.isEmpty){
          return "Field is requried";
        }
      },
      onChanged: onChange,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: pcolor)),
        // contentPadding: EdgeInsets.symmetric(vertical: 20,horizontal: 15),
        hintText: text!,
        hintStyle: TextStyle(color: pcolor ,fontSize: 13)
      ),

    );
  }
}