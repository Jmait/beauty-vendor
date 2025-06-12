import 'package:dio/dio.dart';

class ApiError {
  int? statusCode;
  int? errorStatusCode = 0;
  String errorDescription = '';
  ApiError({this.errorDescription = '', this.statusCode});

  ApiError.fromDio(Object dioError) {
    _handleError(dioError);
  }

  void _handleError(Object error) {
    if (error is DioException) {
      DioException dioError = error; // as DioError;
      switch (dioError.type) {
        case DioExceptionType.connectionError:
          errorDescription = 'Please check your data connection';
          break;
        case DioExceptionType.cancel:
          errorDescription = 'Request cancelled. please try again later';
          break;
        case DioExceptionType.connectionTimeout:
          errorDescription =
              'Connection timeout. Seems you have low internet connection';
          break;
        case DioExceptionType.unknown:
          errorDescription = 'Please check your internet connection.';
          break;

        case DioExceptionType.receiveTimeout:
          statusCode = dioError.response?.statusCode;
          //Todo extract your response error
          errorDescription = 'Network timeout';
          errorStatusCode = 400;
          switch (statusCode) {
            case 401:
              errorDescription =
                  extractDescriptionFromResponse(dioError.response);
              errorStatusCode = extraStatusCode(dioError
                  .response); // the error description are okay. Want a dynamic response base on status code
              break;
            case 422:
              errorDescription =
                  extractDescriptionFromResponse(dioError.response);
              break;
            case 404:
              errorDescription =
                  extractDescriptionFromResponse(dioError.response);
              statusCode = extraStatusCode(dioError.response);
              break;
            case 400:
              print(dioError.response?.data);
              errorDescription =
                  extractDescriptionFromResponse(dioError.response);
              statusCode = extraStatusCode(dioError.response);
              break;
            case 402:
              errorDescription =
                  extractDescriptionFromResponse(dioError.response);
              statusCode = extraStatusCode(dioError.response);
              break;
            case 409:
              errorDescription =
                  extractDescriptionFromResponse(dioError.response);
              statusCode = extraStatusCode(dioError.response);
              break;
            case 500:
              errorDescription =
                  extractDescriptionFromResponse(dioError.response);
              statusCode = extraStatusCode(dioError.response);
              break;
            default:
              errorDescription = 'Unknown error occured';
              statusCode = extraStatusCode(dioError.response);
          }
          // this.errorDescription =
          //     extractDescriptionFromResponse(dioError.response);
          break;
        case DioExceptionType.sendTimeout:
          errorDescription = 'Time out';
          break;
        default:
          //errorDescription = 'Something went wrong';
          statusCode = extraStatusCode(dioError.response);
          errorDescription = extractDescriptionFromResponse(dioError.response);
      }
    } else {
      errorDescription = 'Unknown error occur, try again';
    }
  }

  int? extraStatusCode(Response? response) {
    int? statusCodes = 0;
    try {
      if (response?.data != null && response?.data['statusCode'] != null) {
        statusCodes = response?.data['statusCode'];
      } else {
        statusCodes = response?.statusCode;
        if (statusCodes == 401) {
          // _navigationService.pushReplacement(loginView);
          // _toastService.showToast(message: 'Your session has expired');
        }
      }
    } catch (e) {
      statusCodes = response?.statusCode ?? 0;
    }

    return statusCodes;
  }

  extractDescriptionFromResponse(Response? response) {
    String? message = '';
    print(response?.data);
    try {
      if (response?.data != null && response?.data['message'] != null) {
        message = response?.data['message'];
      } else {
        message = response?.statusMessage;
      }
    } catch (error) {
      message = response?.statusMessage ?? error.toString();
    }

    return message;
  }

  @override
  String toString() => errorDescription;
}

class ApiResponse<T> {
  String? message;
  int statusCode = 0;
  dynamic data;
  bool? isSuccess = false;
  ApiResponse(
      {this.message, this.statusCode = 0, this.isSuccess = false, this.data});
}
