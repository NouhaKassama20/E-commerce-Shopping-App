import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:online_stores_app/screens/sign_up.dart';
import '../main.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

class loginScreen extends StatelessWidget{

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  Future login(BuildContext context) async{
     if(username.text=="" || password.text==""){
       Fluttertoast.showToast(
         msg: "Username and password are both required",
         toastLength: Toast.LENGTH_LONG,
         gravity:  ToastGravity.CENTER,
         backgroundColor: Colors.red,
         fontSize: 16.0,
       );
     }
     else{
       var url = "http://192.168.43.75/flutter_app_background/login.php";
       var response = await http.post(Uri.parse(url), body: {
         "username" : username.text,
         "password" : password.text,
       });
       var data = json.decode(response.body);
       if(data == "success"){
         Navigator.push(
           context,
           MaterialPageRoute(
             builder: (context) => homePage(title: '',),
           ),
         );
       }
       else{
         Fluttertoast.showToast(
           msg: "The user and password combination doesn't exist",
           toastLength: Toast.LENGTH_LONG,
           gravity:  ToastGravity.CENTER,
           backgroundColor: Colors.red,
           fontSize: 16.0,
         );
       }
     }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/login/loginImage.jpg"),
              fit: BoxFit.cover,
          ),
        ),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        
        child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                 Text(
                   "MPFC App",
                   style: TextStyle(
                     fontSize: 60.0,
                     color: Colors.purple,
                   ),
                 ),
                 SizedBox(height: 30.0,),
                 TextField(
                   controller: username,
                   decoration: InputDecoration(
                     fillColor: Colors.white70,
                     filled: true,
                     contentPadding: EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
                     prefixIcon: Icon(
                       Icons.person,
                     ),
                     hintText: "Username",
                     border: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(32.0)
                     )
                   ),
                 ),
                 SizedBox(height: 15.0,),
                 TextField(
                    controller: password,
                    obscureText: true,
                    decoration: InputDecoration(
                        fillColor: Colors.white70,
                        filled: true,
                        contentPadding: EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
                        prefixIcon: Icon(
                          Icons.lock,
                        ),
                        hintText: "Password",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(32.0)
                        )
                    ),
                 ),
                 SizedBox(height: 15.0,),
                 ButtonTheme(
                   minWidth: 200.0,
                   height: 50.0,
                   child: ElevatedButton.icon(
                     style: ElevatedButton.styleFrom(
                         backgroundColor: Colors.purple,
                         foregroundColor: Colors.white,
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(30),
                         )
                     ),
                     onPressed: (){
                       login(context);
                     },
                     icon: Icon(Icons.login, color: Colors.white,),
                     label: Text("Login"),
                   ),
                 ),
                 SizedBox(height: 20.0,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Text(
                         "Don't have an account",
                         style: TextStyle(color: Colors.black54),
                     ),
                     GestureDetector(
                       onTap: (){
                         Navigator.push(
                           context,
                           MaterialPageRoute(
                             builder: (context) => sign_upScreen(),
                           ),
                         );
                       },
                       child: Text(
                         "Sign up",
                         style: TextStyle(
                           fontWeight: FontWeight.bold,
                           color: Colors.black87
                         ),
                       ),
                     ),
                   ],
                 ),
              ],
            ),
        ),
      ),
    );
  }
}



