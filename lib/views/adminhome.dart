import 'package:chya_shop/provider/home_provider.dart';
import 'package:chya_shop/views/login.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Adminhome extends StatelessWidget {
  const Adminhome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: 
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,

      children: [
      Center(
        child: CircularProgressIndicator(color: Colors.redAccent,),
        

      ),
      IconButton(onPressed: ( ){
        final provider = Provider.of<HomeProvider>(context,listen:false);
        provider.logout();
            ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Successfully logged out"),
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 2),
                          ),
                        );
                    Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => Login()),
                          (route) => false,
                        );
        
        
      }, icon: Icon(Icons.logout_outlined))
    ],),);
  }
}