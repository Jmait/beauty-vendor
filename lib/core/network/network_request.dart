import 'package:beauty_connect_vendor/core/network/storage.dart';
import 'package:dio/dio.dart';

import 'network_error.dart';

class NetworkProvider {
  static const Duration connectTimeout = Duration(seconds: 60);
  static const Duration recievedTimeout = Duration(seconds: 60);
  static const Duration sendTimeout = Duration(seconds: 60);

  Dio dio = Dio();

  Future<Response> call(String path, RequestMethod method, bool isProtected,
      {Map<String, dynamic>? queryParams,
      Map<String, dynamic>? data,
      FormData? formData}) async {
    Response response;
    var params = queryParams ?? {};
    params.addAll(requiredParams);
    String? token = await AccessToken.getToken();
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://beautyconnect-backend.onrender.com/v1',
        headers: {
          'authorization': isProtected ? 'Bearer $token' : null,
        },
        connectTimeout: connectTimeout,
        receiveTimeout: recievedTimeout,
        sendTimeout: sendTimeout,
      ),
    );
    try {
      switch (method) {
        case RequestMethod.post:
          print(path);
          response = await dio.post(path,
              queryParameters: params, data: data ?? formData);
          break;
        case RequestMethod.get:
          response = await dio.get(path, queryParameters: params);
          break;
        case RequestMethod.put:
          response = await dio.put(path, queryParameters: params, data: data);
          break;
        case RequestMethod.patch:
          response = await dio.patch(path, queryParameters: params, data: data);
          break;
        case RequestMethod.delete:
          response =
              await dio.delete(path, queryParameters: params, data: data);
          break;
        case RequestMethod.upload:
          throw UnimplementedError();
      }
      return response;
    } on DioException catch (error, stackTrace) {
      print(error);
      ApiError.fromDio(error);
      // print(error.response);
      var apiError = ApiError.fromDio(error);
      return Future.error(apiError, stackTrace);
    }
  }

  Map<String, dynamic> get requiredParams {
    //Todo add all required params for your endpoint here if any
    Map<String, dynamic> params = {};
    return params;
  }
}

enum RequestMethod { post, get, put, delete, upload, patch }
