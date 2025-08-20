import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_request.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:dio/dio.dart';

class AuthApis implements AuthApiAbsctract {
  final NetworkProvider _networkProvider = NetworkProvider();
  @override
  Future emailExist(String? email) async{
   Response response = await _networkProvider.call(
      '/user/email-exist',
      RequestMethod.post,
      false,
      data: {"email":email},
    );
    return response;
  }

  @override
  Future login(LoginRequestBody body) async {
    Response response = await _networkProvider.call(
      '/user/authenticate',
      RequestMethod.post,
      false,
      data: body.toJson(),
    );
    return response;
  }

  Future getPasswordResetCode(String? email) async {
    Response response = await _networkProvider.call(
      '/forgot-password',
      RequestMethod.post,
      false,
      data: {'email': email},
    );
    return response;
  }

  Future resendToken(String? codeToken) async {
    Response response = await _networkProvider.call(
      '/resend-otp',
      RequestMethod.post,
      false,
      data: {
        'codeToken': codeToken,
      },
    );
    return response;
  }

  Future resetPassword(String? code, codeToken, String password) async {
    Response response = await _networkProvider.call(
      '/reset-password',
      RequestMethod.post,
      false,
      data: {
        'codeToken': codeToken,
        'code': code,
        'password': password,
      },
    );

    return response;
  }

  Future ve(String? code, password) async {
    Response response = await _networkProvider.call(
      '/reset-password',
      RequestMethod.post,
      false,
      data: {
        'codeToken': code,
        'password': password,
      },
    );

    return response;
  }

  Future verifyPassResetOtp(String? codeToken, code) async {
    print(codeToken);
    print(code);
    Response response = await _networkProvider.call(
      '/verify-otp',
      RequestMethod.post,
      false,
      data: {
        'codeToken': codeToken,
        'code': code,
      },
    );

    return response;
  }

  @override
  Future signup(SignupRequestBody body) async {
    Response response = await _networkProvider.call(
      '/user',
      RequestMethod.post,
      false,
      data: body.toJson(),
    );
    return response;
  }

  Future editProfie(EditProfileBody body) async {
    Response response = await _networkProvider.call(
      '/user',
      RequestMethod.patch,
      true,
      data: body.toJson(),
    );
    return response;
  }

  @override
  Future userActivities(String status) async {
    print(globalBusinessId);
    Response response = await _networkProvider.call(
      '/booking?businessId=$globalBusinessId&page=1&limit=100&status=$status',
      RequestMethod.get,
      true,
    );
    return response;
  }

  @override
  Future profile() async {
    Response response = await _networkProvider.call(
      '/user',
      RequestMethod.get,
      true,
    );
    return response;
  }

  @override
  Future deleteProfile() async {
    Response response = await _networkProvider.call(
      '/user',
      RequestMethod.delete,
      true,
    );
    return response;
  }

  Future changePassword(ChangePasswordBody body) async {
    Response response = await _networkProvider.call(
      '/user/change-password',
      RequestMethod.patch,
      true,
      data: body.toJson(),
    );
    return response;
  }
}
