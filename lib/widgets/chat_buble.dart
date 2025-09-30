import 'package:flutter/material.dart';
import 'package:flutter_application_2/constans.dart';
import 'package:flutter_application_2/models/message.dart';

class ChatBuble extends StatelessWidget {
  const ChatBuble({
    super.key,
    required this.message,
  });
 final Message message;

  @override
  Widget build(BuildContext context) {
    return Align(
     alignment: Alignment.centerLeft,
    child: Container(
     padding: EdgeInsets.only(left: 16,top: 30,bottom: 30,right: 30),
     margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
     decoration: BoxDecoration(
       borderRadius: BorderRadius.only(
         topLeft: Radius.circular(32),
         topRight: Radius.circular(32),
         bottomRight: Radius.circular(32),
       ),
       color: KPrimaryColor,
     ),
     child: Text(message.message,
     style: TextStyle(
       color: Colors.white,
     ),),),
    );
  }
}



class ChatBubleForFrind extends StatelessWidget {
  const ChatBubleForFrind({
    super.key,
    required this.message,
  });
 final Message message;

  @override
  Widget build(BuildContext context) {
    return Align(
     alignment: Alignment.centerRight,
    child: Container(
     padding: EdgeInsets.only(left: 16,top: 30,bottom: 30,right: 30),
     margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
     decoration: BoxDecoration(
       borderRadius: BorderRadius.only(
         topLeft: Radius.circular(32),
         topRight: Radius.circular(32),
         bottomLeft: Radius.circular(32),
       ),
       color: KPrimaryColor,
     ),
     child: Text(message.message,
     style: TextStyle(
       color: Color(0xff006D84),
     ),),),
    );
  }
}