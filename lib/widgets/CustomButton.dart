import 'dart:ffi';

import 'package:chat_app/constants/colors.dart';
import 'package:flutter/material.dart';

class Custombutton extends StatelessWidget {
  Custombutton({super.key, required this.text,required this.ontap});
  String? text;
  VoidCallback? ontap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        alignment: Alignment.center,
        height: 46,
        width: double.infinity,
      
        decoration: BoxDecoration(
          color: pcolor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(text!, style: TextStyle(color: SecColor, fontSize: 20)),
      ),
    );
  }
}
