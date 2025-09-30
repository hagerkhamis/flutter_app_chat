import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_2/constans.dart';
import 'package:flutter_application_2/models/message.dart';
import 'package:flutter_application_2/widgets/chat_buble.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatPage extends StatelessWidget{
  final  _controller = ScrollController();

  
static String id= 'ChatPage';  

 CollectionReference messages = FirebaseFirestore.instance.collection(kMessagesCollections);
 TextEditingController controller =TextEditingController();


@override 
Widget build(BuildContext context){
   var email=ModalRoute.of(context)!.settings.arguments ;
  return StreamBuilder<QuerySnapshot>(
  stream: messages.orderBy(kCreatedAt,descending: true).snapshots(),
    builder: (context, snapshot) {   
     if(snapshot.hasData){
     List<Message> messagesList = [];
     for(int i=0;i<snapshot.data!.docs.length;i++){
      messagesList.add(Message.fromJson(snapshot.data!.docs[i]));
     }
       return Scaffold(
 appBar: AppBar(
  automaticallyImplyLeading: false,
  backgroundColor: KPrimaryColor,
  title:Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    Image.asset(kLogo,
    height: 50,),
    Text('chat',style: TextStyle(color: Colors.white),)
  ],)

 ),
 body: Column(
   children: [
     Expanded(
       child: ListView.builder(
        reverse: true,
        controller: _controller,
        itemCount: messagesList.length,
        itemBuilder: (context, index){
          return  messagesList[index].id==email ?ChatBuble
          (message: messagesList[index],
          ):ChatBubleForFrind(message: messagesList[index]);
        
        }),
     ),
   Padding(
     padding: const EdgeInsets.all(16),
     child: TextField(
      controller: controller,
      onSubmitted: (data){
          messages.add({
            kMassage:data,
            kCreatedAt:DateTime.now(),'id':email });
          controller.clear();
         _controller.animateTo(
        0,
        duration: const Duration(seconds: 1),
    curve: Curves.easeIn,
    
 );
      },
      decoration: InputDecoration(
        hintText: 'Send Message',
        suffix: Icon(Icons.send,color: KPrimaryColor,),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: KPrimaryColor,
          )
        )
      ),
     ),
   )
   
   ],
 )
);
     }else{
      return Text('Loading...');
     }
    }
  );

}
}

