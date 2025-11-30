import 'package:chya_shop/api/network_status.dart';

class ApiResponse {
  dynamic data;
  String? errorMessage;
  NetworkStatus? networkStatus;

  ApiResponse({this.data,this.errorMessage,this.networkStatus});

}