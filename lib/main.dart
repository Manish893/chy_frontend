import 'package:chya_shop/provider/home_provider.dart';
import 'package:chya_shop/provider/login_provider.dart';
import 'package:chya_shop/provider/register_provider.dart';
import 'package:chya_shop/views/home.dart';
import 'package:chya_shop/views/login.dart';
import 'package:chya_shop/views/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_)=> RegisterProvider()),
    ChangeNotifierProvider(create: (_)=> LoginProvider()),
    ChangeNotifierProvider(create: (_) => HomeProvider()),
    ],
    child: const MyApp(),
    ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreen() ,
    );
  }
}

 