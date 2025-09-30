import 'package:flutter_application_2/constans.dart';

class Message {
 final String message;
final String id;
  Message(this.message, this.id);
  factory Message.fromJson(jsonData){
    return Message(jsonData[kMassage],jsonData['id']);
  }
}