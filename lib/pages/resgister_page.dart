

import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/constans.dart';
import 'package:flutter_application_2/helper/show_snak_bar.dart';
import 'package:flutter_application_2/pages/chat_page.dart';
import 'package:flutter_application_2/pages/login_page.dart';
import 'package:flutter_application_2/widgets/custom_button.dart';
import 'package:flutter_application_2/widgets/custom_text_filed.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class ResgisterPage extends StatefulWidget{
  ResgisterPage({ Key?key});

 static String id ='RegisterPage';

  @override
  State<ResgisterPage> createState() => _ResgisterPageState();
}

class _ResgisterPageState extends State<ResgisterPage> {
 String? email;

 String? password;

 bool isLoading= false;

 GlobalKey<FormState> formkey=GlobalKey();

@override
Widget build (BuildContext context){
  return ModalProgressHUD(
    inAsyncCall: isLoading,
    child: Scaffold(
        backgroundColor: KPrimaryColor,
        body:Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formkey,
            child: ListView(
                children: [
                  SizedBox(height: 75,),  
                  Image.asset('assets/image/scholer.PNG',
                            height: 100,
                  ),
                  Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                    children: [  
                      Text('Scholer Chat',
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontFamily: 'pacifico'
                      ),),
                    ],
                  ),
                    SizedBox(height: 75,),  
                    Row(
                      children: [
                        Text('REGISTER',
                                   style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                                   
                                    ),
                                    ),
                      ],
                    ),
                const SizedBox(
                      height: 20,
                      ),
                  CustomFormTextFiled(
                    onChanged: (data){
                      email = data;
            
                    },
            
                    hintText: 'Email',
                  ),
                  SizedBox(
                      height: 10,
                      ),
                      CustomFormTextFiled(
                             onChanged: (data){
                      password = data;
            
                    },
                    hintText: 'Password',
                  ),
                   SizedBox(
                      height: 20,
                  ),
                   CustomButton(
                     onTap: ()async{
                      if (formkey.currentState!.validate()) {
                        isLoading=true;
                        setState(() {
                          
                        });
    try{
              
          await registerUser();
         Navigator.pushNamed(context, ChatPage.id,arguments: email);
    }on FirebaseAuthException catch(ex){
    if(ex.code=='weak password'){
      showSnackBar(context,'weak password');
    }else if(ex.code=='email-already-in-use'){
        showSnackBar(context, 'email already exists');
    }
              
    }catch(ex){
      showSnackBar(context, 'there was an error');
    }
    isLoading=false;
    setState(() {
      
    });                 
    }else{} 
             
                    
                     },
                    text: 'REGISTER',
                   ),
                     SizedBox(
                      height: 10,
                  ),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
              Text('already have an account?', 
              style: TextStyle(
                color: Colors.white,
              
              ),),
                GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Text('  Login',style: TextStyle(
                    color: Color(0xFFC7EDE6),
                  ),),
                ),
                    ],
                   ),
                   Spacer(
                    flex: 3,
                   ),
                ],
              ),
          ),
          ),
        ),
  );
  }


Future<void> registerUser() async {
  UserCredential user= await FirebaseAuth.instance.
      createUserWithEmailAndPassword(
                  email: email!, password: password!);
}
}
