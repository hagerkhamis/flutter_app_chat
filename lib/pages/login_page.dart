import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/constans.dart';
import 'package:flutter_application_2/helper/show_snak_bar.dart';
import 'package:flutter_application_2/pages/chat_page.dart';
import 'package:flutter_application_2/pages/resgister_page.dart';
import 'package:flutter_application_2/widgets/custom_button.dart';
import 'package:flutter_application_2/widgets/custom_text_filed.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginPage extends StatefulWidget{
  LoginPage({Key? key}) : super(key: key);
static String id='login page';
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLoading= false;

 GlobalKey<FormState> formkey=GlobalKey();
String? email, password;
@override
 Widget build(BuildContext context){
    return ModalProgressHUD(
          inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: KPrimaryColor,
        body:Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formkey,
            child: ListView(
            //  mainAxisAlignment: MainAxisAlignment.center,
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
                      Text('lOGIN',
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
                    email=data;
                  },
                  hintText: 'Email',
                ),
                SizedBox(
                    height: 10,
                    ),
                   
                    CustomFormTextFiled(
                      obscureText: true,
                       onChanged: (data){
                    password=data;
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
              
          await loginUser();
          Navigator.pushNamed(context, ChatPage.id,arguments: email);
    }on FirebaseAuthException catch(ex){
    if(ex.code=='user-not-found'){
      showSnackBar(context,'user-not-found');
    }else if(ex.code=='wrong-password'){
        showSnackBar(context, 'wrong-password');
    }
              
    }catch(ex){
      showSnackBar(context, 'there was an error');
    }
    isLoading=false;
    setState(() {
      
    });                 
    }else{} },
                    text:'LOGIN'
                   ),
                     SizedBox(
                    height: 10,
                ),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
            Text('dont\'t have an account ?', 
            style: TextStyle(
              color: Colors.white,
            
            ),),
              GestureDetector(
                onTap: (){
                  Navigator.pushNamed(context, ResgisterPage.id);
                },
                child: Text('  Register',style: TextStyle(
                  color: Color(0xFFC7EDE6),
                ),),
              ),
                    ],
                   ),
                SizedBox(height: 40),

              ],
            ),
          ),
        ) ,
      ),
    );
  }
  
  Future<void> loginUser() async {
    UserCredential user= await FirebaseAuth.instance.
    signInWithEmailAndPassword(email: email!, password: password!);
  }
}
