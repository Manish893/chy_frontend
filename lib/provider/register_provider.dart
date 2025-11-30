import 'package:chya_shop/api/api_response.dart';
import 'package:chya_shop/api/api_service.dart';
import 'package:chya_shop/api/api_service_impl.dart';
import 'package:chya_shop/api/network_status.dart';
import 'package:chya_shop/module/register_module.dart';
import 'package:flutter/widgets.dart';

class RegisterProvider extends ChangeNotifier {
  String? name;
  String? email;
  String? password;
  String? errorMessage;
  bool isPasswordVisible = true;

  void togglePasswordVisible () {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }
  setName(String value){
    name = value;
    notifyListeners();
  }
  setEmail(String value){
    email = value;
    notifyListeners();
  }
  setPassword(String value){
    password = value;
    notifyListeners();
  }
  ApiService service= ApiServiceImpl();
  NetworkStatus _setRegisterStatus = NetworkStatus.idle;
  NetworkStatus get getRegisterStatus => _setRegisterStatus;

  setRegisterStatus(NetworkStatus status){
    _setRegisterStatus = status;
    notifyListeners();
  }
  submitData() async{
    print("data after submit");
    print('Name${name}');
    print("email${email}");
    print("password${password}");
     setRegisterStatus(NetworkStatus.loading);
    RegisterModule module = RegisterModule(name: name,email: email,password: password);


    try{
      ApiResponse response = await service.registerUser(module);
      if(response.networkStatus == NetworkStatus.success){
      setRegisterStatus(NetworkStatus.success);
      }else if(response.networkStatus == NetworkStatus.error){
        setRegisterStatus(NetworkStatus.error);
        errorMessage = response.errorMessage;
        print('error in try ${errorMessage}');
        
      
      }

    }catch(err){
      print('Error while posting data${err.toString()}');
      errorMessage = err.toString();
      

    }

  }
  

}