import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:sample_login/signup_screen.dart';

//import 'package:google_fonts/google_fonts.dart';
void main() {
  runApp(const MainApp());
}




class MainApp extends StatelessWidget{

  const MainApp({super.key});

  Widget build(BuildContext context){
    return const MaterialApp(
      home: LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final control = TextEditingController();
  TextEditingController emailcontrol= TextEditingController();
  TextEditingController password= TextEditingController();

  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(child: 
        
        Form(
            key: formkey,
            child: Column(
          children: [
            // SizedBox(
            //   height: 100,
            // ),
            //Image(image: AssetImage('asset/logo.jpg')),
            Image.asset(
              'asset/images/logo.jpg',
              height: 150,
              width: 150,
            ),
            Text(
              'Login',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            //   Container(alignment: Alignment.center,
            //   height: 100,
            // //  width: MediaQuery.of(context).size.width-700,
            //   //color: Colors.blue,
            //   decoration: BoxDecoration(borderRadius: new BorderRadius.all(Radius.circular(3.0))),
            //   padding: EdgeInsets.only(left: 50,right: 50,top:50,bottom: 50,

            //   ),
            //  child:  const

            Container(
              padding: EdgeInsets.only(top: 30, bottom: 30),
              width: MediaQuery.of(context).size.width - 300,
              child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  child: TextFormField(
                    controller: emailcontrol,
                    validator: (value) {
                      if(value==null || value.isEmpty)
                      {
                       return 'please enter email';
                      } else if(!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)){
                        return 'please enter correct email';
                      }
                    },
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(15))),
                      hintText: 'email',
                      icon: Icon(Icons.email),
                    ),
                    
                  )),
              // style: GoogleFonts.poppins(fontSize:18,
              // color:Colors.black
              //  ),
              // maxLines: 1,
            ),
            Container(
              width: MediaQuery.of(context).size.width - 300,
              padding: const EdgeInsets.only(top: 10,bottom: 30),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                child: TextFormField(
                  controller: password,
                  validator: (value){
                    if(value==null||value.isEmpty)
                    {
                      return 'please enter the value';
                    }else if(value.length<8)
                    {
                      return 'password must contain 8 letters';
                    }
                  },
                  keyboardType: TextInputType.visiblePassword,
                  decoration: const InputDecoration(
                      border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                          borderRadius: BorderRadius.all(Radius.circular(15))),
                      hintText: 'password',
                      icon: Icon(Icons.password),
                      hintStyle: TextStyle(fontSize: 18)),
                ),
              ),
            ),

            Container(
              margin:EdgeInsets.only(bottom: 30),
              height: 80,
              width: MediaQuery.of(context).size.width-350,
              //   color: Colors.blue,
              decoration: const BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.all(Radius.circular(24.0))),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              child: TextButton(
                child: const Text('Login',
                    textAlign: TextAlign.center,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                onPressed: () {
                    if(formkey.currentState!.validate())
                    {
                      print('email:${emailcontrol.text}');
                      print('password:${password.text}');
                    }

                  print("submit details");
                },
              ),
            ),

            GestureDetector(
              onTap: (){
                print("tap to new screen");
              },
              child: const Text('Forget password?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20,
              fontWeight: FontWeight.bold),),
            ),

            Spacer(
              flex: 20,
            ),

           // SizedBox(height: 400, width: 60,),

            const Text("Don't have account?",style:TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            // TextField(
            //   onChanged: (text){
            //     print("hello");
            //   },
            // )
            //     ),

            InkWell(child:Text('Sign Up', 
            selectionColor: Colors.blue,
            style: TextStyle(fontSize: 30, color: Colors.blue),),onTap: ()async{

if (context.mounted) {
              
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const SignupScreen()),
  );

           //   Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const SignupScreen()));
}

              print("comes here");
            },)
          ],
        )),
      ),
      );
  
  }
}

