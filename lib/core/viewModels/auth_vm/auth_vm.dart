import 'package:beauty_connect_vendor/core/apis/auth/auth_api.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/apis/file_upload/file_upload.dart';
import 'package:beauty_connect_vendor/core/apis/file_upload/uploaded_model.dart';
import 'package:beauty_connect_vendor/core/apis/services/services_api.dart';
import 'package:beauty_connect_vendor/core/model/auth/activies.model.dart';
import 'package:beauty_connect_vendor/core/model/auth/profile.model.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/network/storage.dart';
import 'package:beauty_connect_vendor/core/utils/utils.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/app_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

String? globalImageUrl;
String? userInitials;
String? globalBusinessId;

class AuthViewModel extends BaseModel implements AuthApiAbsctract {
  final AuthApis _apis = AuthApis();
  final FileUploadApi _fileApi = FileUploadApi();
  BusinessProfileModel? _businessProfileModel;
  BusinessProfileModel? get businessModel => _businessProfileModel;
  String? _firstName;
  String? _lastName;
  String? _email;
  String? _phoneNumber;
  String? _profileImage;
  String? _myId;
  String? _isBusinessSetup = 'No';
  String? get isBusinessSetup => _isBusinessSetup;
  String? get myId => _myId;
  String? get firstName => _firstName;
  String? get email => _email;
  String? get phone => _phoneNumber;
  String? get lastName => _lastName;
  String? get profileImage => _profileImage;
  String? _resetCodeToken;
  String? get resetCodeToken => _resetCodeToken;

  bool _notVisibleTwo = true;
  bool _notVisibleOne = true;
  bool get isVisibleOne => _notVisibleOne;
  bool get isVisibleTwo => _notVisibleTwo;
  // List<AwaitingReviewData>? _awaitingReviewData = [];
  // List<AwaitingReviewData>? get awaitingReview => _awaitingReviewData;
  @override
  Future emailExist(String? email)async {
      try {
        setBusy(true);
        Response response=  await _apis.emailExist(email);
        return ApiResponse(isSuccess: response.data['data']['isExist'], message: 'Your email is attached to existing account');
    
      } catch (e) {
        return ApiResponse(isSuccess: false, message: 'Something went wrong ');
      }finally{
        setBusy(false);
      }
  }

  void setEmail(String? email){
    _email= email?.trim().toLowerCase();
  }

  void setVisibilityOne(bool v) {
    _notVisibleOne = v;
    notifyListeners();
  }

  void setVisibilityTwo(bool v) {
    _notVisibleTwo = v;
    notifyListeners();
  }

  Future startupDecision() async {
    String? isLoggedIn = await getPrefString('isLoggedIn');
    if (isLoggedIn == 'Yes') {
      return true;
    } else {
      await DeleteExistingData.delete();
      return false;
    }
  }

  @override
  Future<ApiResponse> login(LoginRequestBody body) async {
    try {
      setBusy(true);
      await DeleteExistingData
          .delete(); //Delete any exisiting data from flutter secure storage
      Response response = await _apis.login(body);

      await WriteToStorage.write(
          'accessToken', response.data['data']['accessToken']);
      writetoSharePrefernce('isLoggedIn', 'Yes');
      setBusy(false);
      return ApiResponse(
          message: response.data['message'], statusCode: 0, isSuccess: true);
    } catch (e) {
      print(e);
      setBusy(false);
      return ApiResponse(message: e.toString(), statusCode: 1);

      // return e as dynamic;
    }
  }

  Future uploadImageFile(XFile filePath) async {
    try {
      setBusy(true);
      Response response = await _fileApi.uploadFile(filePath);
      FileUploadedModel model = FileUploadedModel.fromJson(response.data);
      globalImageUrl = model.data?[0].fileUrl;
      _profileImage = model.data?[0].fileUrl;
      setBusy(false);
    } catch (e) {
      debugPrint('$e');
    }
  }

  Future<ApiResponse> resetPassword(
      String? code, String? codeToken, password) async {
    try {
      setBusy(true);
      await _apis.resetPassword(code, codeToken, password);
      setBusy(false);
      return ApiResponse(
        message: 'Password reset successfully',
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(message: '$e', statusCode: 1, isSuccess: false);
    }
  }

  Future<ApiResponse> verifyPassResetOtp(
      {String? codeToken, String? code}) async {
    try {
      setBusy(true);
      Response response = await _apis.verifyPassResetOtp(codeToken, code);
      setBusy(false);
      return ApiResponse(
        message: response.data['data']['message'],
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(message: '$e', statusCode: 1, isSuccess: false);
    }
  }

  Future<ApiResponse> getResetPasswordCode(String? email) async {
    try {
      setBusy(true);
      Response response = await _apis.getPasswordResetCode(email);
      _resetCodeToken = response.data['data']['id'];
      setBusy(false);
      return ApiResponse(
        message: 'Password reset code sent',
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(message: '$e', statusCode: 1, isSuccess: false);
    }
  }

  @override
  Future<ApiResponse> signup(SignupRequestBody body) async {
    try {
      setBusy(true);
      Response response = await _apis.signup(body);

      await WriteToStorage.write(
          'accessToken', response.data['data']['accessToken']);
      setBusy(false);
      return ApiResponse(
        message: response.data['message'],
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      print(e);
      setBusy(false);
      return ApiResponse(message: e.toString(), statusCode: 1);
    }
  }

  @override
  Future userActivities(String status) async {
    try {
      setBusy(true);
       await _apis.userActivities(status);
      // ActivitiesModel model = ActivitiesModel.fromJson(response.data);
      setBusy(false);
    } catch (e) {
      print(e);
      setBusy(false);
    }
  }

  @override
  Future<ApiResponse> profile() async {
    try {
      setBusy(true);
      Response response = await _apis.profile();
      print(response);
      BusinessProfileModel? model =
          BusinessProfileModel.fromJson(response.data);
      print('data ${model.data}');    
      _isBusinessSetup = await getPrefString('isBusinessSetUp');
      _businessProfileModel = model;

      
      print(model.data?.business?.address);
      globalBusinessId = model.data!.business?.id;
      _firstName = response.data['data']['firstName'];
      _lastName = response.data['data']['lastName'];
      _phoneNumber = response.data['data']['phoneNumber'];
      _email = response.data['data']['email'];
      _profileImage = response.data['data']['image'];
      globalImageUrl = response.data['data']['image'];
      _myId = response.data['data']['id'];

      if (_profileImage != null && _profileImage!.isNotEmpty) {
        writetoSharePrefernce('profileImage', _profileImage.toString());
      }
      userInitials = '${_firstName![0]}${_lastName![0]}';
      setBusy(false);
      return ApiResponse(
        message: 'Profile successfully fetched',
        isSuccess: false,
      );
    } catch (e) {
      print(e);
      setBusy(false);
      return ApiResponse(
        message: e.toString(),
        isSuccess: false,
      );
    }
  }

  @override
  Future deleteProfile() async {
    try {
      setBusy(true);
      await _apis.deleteProfile();
      setBusy(false);
      return ApiResponse(
        message: 'Account successfully deleted',
        statusCode: 1,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(message: '$e', statusCode: 0);
    }
  }

  Future changePassword(ChangePasswordBody body) async {
    try {
      setBusy(true);
      await _apis.changePassword(body);
      setBusy(false);
      return ApiResponse(
        message: 'Password successfuly changed',
        statusCode: 1,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(message: '$e', statusCode: 0);
    }
  }

  Future<ApiResponse> resetToken(String? codeToken) async {
    try {
      setBusy(true);
      await _apis.resendToken(codeToken);
      setBusy(false);
      return ApiResponse(
        message: 'Password verification sent',
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(message: '$e', statusCode: 1, isSuccess: false);
    }
  }

  Future<ApiResponse> editProfile(EditProfileBody body) async {
    try {
      setBusy(true);
      Response response = await _apis.editProfie(body);
      setBusy(false);
      return ApiResponse(message: response.data['message'], statusCode: 0);
    } catch (e) {
      setBusy(false);
      return ApiResponse(message: '$e', isSuccess: false, statusCode: 1);
    }
  }

  // Future<ApiResponse> getServiceForReviewOrComplain(String userId) async {
  //   try {
  //     Response response =
  //         await _serviceApi.getServiceForReviewOrComplain(userId);
  //     AwaitingReviewModel model = AwaitingReviewModel.fromJson(response.data);
  //     _awaitingReviewData = model.data!.list;
  //     return ApiResponse<AwaitingReviewModel>(
  //         message: '', data: _awaitingReviewData, isSuccess: true);
  //   } catch (e) {
  //     return ApiResponse(message: e.toString(), data: {}, isSuccess: false);
  //   }
  // }
}

class FileUploadVm extends BaseModel {
  final FileUploadApi api = FileUploadApi();
  final ServicesApi _servapi = ServicesApi();
  XFile? _filePicked;
  XFile? get filePicked => _filePicked;
  setFilePicked(XFile? file) {
    _filePicked = file;
    notifyListeners();
  }

  Future uploadFile(XFile? filePath) async {
    try {
      setBusy(true);
      Response response = await api.uploadFile(filePath);
      FileUploadedModel model = FileUploadedModel.fromJson(response.data);
      setBusy(false);
      return model.data?[0].fileUrl;
    } catch (e) {
      setBusy(false);
      debugPrint('$e');
    }
  }

  Future<ApiResponse> updateBusinessImage(
      List<String> images, String? businessId) async {
    try {
      setBusy(true);
      await _servapi.updateBusinessImages(images, businessId);
      setBusy(false);
      return ApiResponse(
        message: 'Image successfully uploaded',
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(
        message: '$e',
        isSuccess: false,
      );
    }
  }
}

class ActivitiesVm extends BaseModel {
  List<ActivitiesList>? _activitiesList = [];
  String? _businessName;
  String? get businessName => _businessName;
  List<ActivitiesList>? get activitiesList => _activitiesList;
  int _currentPage = 0;
  int get currentPage => _currentPage;
  void setCurrentPage(int v) {
    _currentPage = v;
    notifyListeners();
  }

  // Future<bool> getBusinessDirection(num lat, num lng) async {
  //   Uri googleMapsUrl =
  //       Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
  //   if (await canLaunchUrl(googleMapsUrl)) {
  //     launchUrl(googleMapsUrl);
  //     return true;
  //   }
  //   return false;
  // }

  final AuthApis _apis = AuthApis();
  Future userActivities(String status) async {
    try {
      setBusy(true);
      Response response = await _apis.userActivities(status);
      ActivitiesModel model = ActivitiesModel.fromJson(response.data);
      _activitiesList = model.data!.list;

      setBusy(false);
    } catch (e) {
      print('nah me');
      print(e);
      setBusy(false);
    }
  }
}
