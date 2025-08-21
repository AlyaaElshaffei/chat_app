import 'package:chat_app/constants/colors.dart';
import 'package:chat_app/models/chatModel.dart';
import 'package:flutter/material.dart';

class Chatbuble extends StatelessWidget {
   Chatbuble({super.key,required this.message});
 final Chatmodel message;


  @override
  Widget build(BuildContext context) {
    return Align(
       alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.all(10.0),
       
        decoration: BoxDecoration(
          color: pcolor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
            bottomRight: Radius.circular(25),
          ),
        ),
      
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: Text(
         message.message,
          style: TextStyle(color: SecColor, fontSize: 15),
        ),
      ),
    );
  }
}


class FriendChatbuble extends StatelessWidget {
   FriendChatbuble({super.key,required this.message});
 final Chatmodel message;


  @override
  Widget build(BuildContext context) {
    return Align(
       alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.all(10.0),
       
        decoration: BoxDecoration(
          color: Colors.lightBlue,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
            bottomLeft: Radius.circular(25),
          ),
        ),
      
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: Text(
         message.message,
          style: TextStyle(color: SecColor, fontSize: 15),
        ),
      ),
    );
  }
}
