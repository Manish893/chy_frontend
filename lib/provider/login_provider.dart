import 'dart:convert';

import 'package:chya_shop/api/api_response.dart';
import 'package:chya_shop/api/api_service.dart';
import 'package:chya_shop/api/api_service_impl.dart';
import 'package:chya_shop/api/network_status.dart';
import 'package:chya_shop/module/login_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LoginProvider extends ChangeNotifier {
  String? email;
  String? password;
  bool isPasswordVisible = true;
  String? errorMessage;
  String? token;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();


  void setEmail (String value) {
    email=value;
    notifyListeners();

  }
  void setPassword (String value){
    password = value;
    notifyListeners();
  }

  void togglePasswordVisible ( ){
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  NetworkStatus _setLoginStatus = NetworkStatus.idle;
  NetworkStatus get getLoginStatus => _setLoginStatus;

  void setLoginStatus(NetworkStatus status){
    _setLoginStatus = status;
    notifyListeners();
  }


  ApiService service = ApiServiceImpl();

  saveData() async {
    print("login data");
    print("email:${email}");
    print("password:${password}");
    setLoginStatus(NetworkStatus.loading);
    LoginModule module = LoginModule(email: email,password: password);

    try{
    ApiResponse response  = await  service.loginUser(module);
    if(response.networkStatus == NetworkStatus.success){
      setLoginStatus(NetworkStatus.success);
      print("provide data${response.data}");
      final token = response.data['token'];
      final user = response.data['user'];
      await secureStorage.write(key: "jwt_token", value: token);
      await secureStorage.write(key: "user_data", value: jsonEncode(user));

    }else if(response.networkStatus == NetworkStatus.error){
      setLoginStatus(NetworkStatus.error);
      errorMessage = response.errorMessage;
      print('error in try bolock : ${errorMessage}');
      
    }



    }catch(err){
      print("error while loing data${err.toString()}");
      errorMessage = err.toString();
      setLoginStatus(NetworkStatus.error);

    }
  }

  Future<bool> isLoggedIn()async{
    token = await secureStorage.read(key: "jwt_token");

    return token != null;
  }

 

}