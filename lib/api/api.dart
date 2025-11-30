import 'package:chya_shop/api/api_response.dart';
import 'package:chya_shop/api/network_status.dart';
import 'package:dio/dio.dart';

class Api {
  Dio dio = Dio();
  postApi(String url,var data) async{
    try{
      Response response = await dio.post(url,data: data);
      if(response.statusCode == 200 || response.statusCode == 201){
        return ApiResponse(data: response.data,networkStatus: NetworkStatus.success);
      }else{
        return ApiResponse(networkStatus: NetworkStatus.error,errorMessage:'Bad response');
      }

    }on DioError catch(err){
      if(err.response?.statusCode == 400){
         
        return ApiResponse(networkStatus: NetworkStatus.error,errorMessage: err.response?.data['message']);

      }else{
        return ApiResponse(networkStatus: NetworkStatus.error,errorMessage: err.toString());
      }

    }
  }
  
}