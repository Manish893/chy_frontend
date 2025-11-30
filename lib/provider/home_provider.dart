import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class HomeProvider extends ChangeNotifier {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  Map<String,dynamic>? user;

  Future<void> loadUserData ()async{
    
    String? userData = await secureStorage.read(key: 'user_data');
    if(userData != null){
      user = jsonDecode(userData);
      notifyListeners();
    }
  }
    Future<void> logout() async{
    await secureStorage.delete(key: 'jwt_token');
    await secureStorage.delete(key:"user_data");
    
    notifyListeners();
  }

}