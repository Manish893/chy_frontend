import 'dart:convert';

import 'package:chya_shop/provider/login_provider.dart';
import 'package:chya_shop/views/adminhome.dart';
import 'package:chya_shop/views/home.dart';
import 'package:chya_shop/views/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkLogin();
    
  }
 void checkLogin() async{
    final provider = Provider.of<LoginProvider>(context,listen:false);
    final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
    final userDataStr = await secureStorage.read(key: "user_data");
    bool loggedIn = await provider.isLoggedIn();//yesle token check
    if(loggedIn){
      if(userDataStr !=null){
             final user = jsonDecode(userDataStr);
        if(user['role'] == 'admin'){
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Adminhome()), (route) => false);

        }else {

    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Home()), (route) => false);
        }
      }

    }else{
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login()), (route) => false);

    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(color: Colors.yellow[400],),
      ),
    );
  }
}