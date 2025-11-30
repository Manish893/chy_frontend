import 'package:chya_shop/api/api.dart';
import 'package:chya_shop/api/api_const.dart';
import 'package:chya_shop/api/api_response.dart';
import 'package:chya_shop/api/api_service.dart';
import 'package:chya_shop/module/login_module.dart';
import 'package:chya_shop/module/register_module.dart';

class ApiServiceImpl extends ApiService{
  Api api =Api();
  @override
  Future<ApiResponse> registerUser(RegisterModule registerModule)async {
   ApiResponse response = await api.postApi(ApiConst.api + ApiConst.registerUrl, registerModule.toJson());
   return response;
  }

  @override
  Future<ApiResponse> loginUser(LoginModule loginModule)async{
    ApiResponse response = await api.postApi(ApiConst.api + ApiConst.loginUrl, loginModule.toJson());
    print("succcess data print${response.data}");
    return response;
  }
}