import 'package:flutter/material.dart';

class DashBoard extends StatefulWidget{
  const DashBoard({super.key});

  DashBoardState createState() => DashBoardState();

}
class DashBoardState extends State<DashBoard>{

  Widget build(BuildContext context)
  {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
      //  mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Container(
            padding: EdgeInsets.only(top: 30),
          child: const Text('Dashboard',
          style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),),),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

SizedBox(width: 150,),
              Card(
                margin: EdgeInsets.only(left: 100),
                elevation: 34,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(alignment: Alignment.center,
                      padding: const EdgeInsets.all(5),
                      height: 100,width: 100,
                      child:
                      const Icon(Icons.portable_wifi_off_outlined)),
                      const Text('profile', style: TextStyle(color: Colors.black),)
                  ],
                ),

              ),
              SizedBox(width: 50,),
                Card(
                elevation: 34,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      height: 100,width: 100,
                      child:
                      const Icon(Icons.settings)),
                      const Text('settings', style: TextStyle(color: Colors.black),)
                  ],
                ),

              )
            ],
          ),
         // Spacer(flex: 1,),
          SizedBox(height: 100,width: 100,),
           Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

SizedBox(width: 150,),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
                margin:
                 EdgeInsets.only(left: 100),
                elevation: 34,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(alignment: Alignment.center,
                      padding: const EdgeInsets.all(5),
                      height: 100,width: 100,
                      child:
                      const Icon(Icons.logout_outlined)),
                      const Text('logout', style: TextStyle(color: Colors.black),)
                  ],
                ),

              ),
              SizedBox(width: 50,),
                Card(
                elevation: 34,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      height: 100,width: 100,
                      child:
                      const Icon(Icons.logout)),
                      const Text('logout', style: TextStyle(color: Colors.black),)
                  ],
                ),

              )
            ],
          ),


        ],
      ),
    );
  }
}