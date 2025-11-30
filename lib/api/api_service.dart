import 'package:chya_shop/api/api_response.dart';
import 'package:chya_shop/module/login_module.dart';
import 'package:chya_shop/module/register_module.dart';

abstract class ApiService {
  Future<ApiResponse> registerUser(RegisterModule registerModule);
  Future<ApiResponse> loginUser(LoginModule loginModule);
}