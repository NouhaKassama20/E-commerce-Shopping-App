import 'dart:convert';
import 'package:flutter/material.dart';
import '../main.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

class sign_upScreen extends StatelessWidget{

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController repeatedpassword = TextEditingController();

  Future sign_up(BuildContext context) async{
    if(username.text=="" || password.text=="" || repeatedpassword.text==""){
      Fluttertoast.showToast(
        msg: "All fields are required",
        toastLength: Toast.LENGTH_LONG,
        gravity:  ToastGravity.CENTER,
        backgroundColor: Colors.red,
        fontSize: 16.0,
      );
    }
    else{
      if(password.text == repeatedpassword.text){
        var url = "http://192.168.43.75/flutter_app_background/sign_up.php";
        var response = await http.post(Uri.parse(url), body: {
          "username" : username.text,
          "password" : password.text,
        });
        var data = json.decode(response.body);
        if(data == "success"){
          Fluttertoast.showToast(
            msg: "Regisration successful.",
            toastLength: Toast.LENGTH_LONG,
            gravity:  ToastGravity.CENTER,
            backgroundColor: Colors.red,
            fontSize: 16.0,
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => homePage(title: '',),
            ),
          );
        }
        else{
          Fluttertoast.showToast(
            msg: "Sign_up failed.",
            toastLength: Toast.LENGTH_LONG,
            gravity:  ToastGravity.CENTER,
            backgroundColor: Colors.red,
            fontSize: 16.0,
          );
        }
      }else{
        Fluttertoast.showToast(
          msg: "Both password and repeatedpassword have to be the same",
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
            image: AssetImage("assets/login/sign_up.jpg"),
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
              TextField(
                controller: repeatedpassword,
                obscureText: true,
                decoration: InputDecoration(
                    fillColor: Colors.white70,
                    filled: true,
                    contentPadding: EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
                    prefixIcon: Icon(
                      Icons.lock,
                    ),
                    hintText: "Repeated password",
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
                    sign_up(context);
                  },
                  icon: Icon(Icons.login, color: Colors.white,),
                  label: Text("SIGN UP"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}