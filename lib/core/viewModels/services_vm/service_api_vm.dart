import 'dart:async';

import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/apis/services/services_api.dart';
import 'package:beauty_connect_vendor/core/apis/services/services_api_absract.dart';
import 'package:beauty_connect_vendor/core/model/services/business_details.dart';
import 'package:beauty_connect_vendor/core/model/services/categories.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/app_state.dart';
import 'package:beauty_connect_vendor/src/screens/screens.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class ServiceApiVm extends BaseModel implements ServicesAPiAbstract {
  final ServicesApi _api = ServicesApi();
  List<ServiceCategoryApiData>? _serviceCategoryData = [];
  List<Service>? _services = [];
  List<Service>? get services => _services;
  List<ServiceCategoryApiData>? get serviceCategoryData => _serviceCategoryData;
  String? serviceCategoryTitle;
  String? serviceCategoryImage;

  Future<ApiResponse> createBusiness(BusinessSetupRequestBody body) async {
    try {
      // print(body.toJson());
      setBusy(true);
      await _api.createBusiness(body);
      setBusy(false);
      return ApiResponse(
        message: 'Business successfully created',
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(
        message: e.toString(),
        statusCode: 1,
        isSuccess: false,
      );
    }
  }

  @override
  Future getServiceByCategory(String categoryId) {
    // TODO: implement getServiceByCategory
    throw UnimplementedError();
  }

  List<ServiceCategory>? _serviceCategory = [];
  List<ServiceCategory>? get serviceCategory => _serviceCategory;
  Future<ApiResponse> getMyBusinessCategory(String businessId) async {
    setBusy(true);
    try {
      Response res = await _api.getMybusinessCategory(businessId: businessId);
      BusinessDetailsModel model = BusinessDetailsModel.fromJson(res.data);
      _serviceCategory = model.data!.serviceCategory;
      // print(_serviceCategory!.length);
      setBusy(false);
      return ApiResponse(message: 'success', statusCode: 1, isSuccess: true);
    } catch (e) {
      setBusy(false);
      return ApiResponse(
        message: e.toString(),
        statusCode: 0,
        isSuccess: false,
      );
    }
  }

  BusinessDetailsModel? _businessDetailsModel;
  BusinessDetailsModel? get businessDetailsModel => _businessDetailsModel;
  Future<ApiResponse> getMyBusinessDetails(String businessId) async {
    setBusy(true);
    try {
      Response res = await _api.getBusinessDetails(businessId);
      BusinessDetailsModel model = BusinessDetailsModel.fromJson(res.data);
      _businessDetailsModel = model;
      setBusy(false);
      return ApiResponse(message: 'success', statusCode: 1, isSuccess: true);
    } catch (e) {
      setBusy(false);
      return ApiResponse(
        message: e.toString(),
        statusCode: 0,
        isSuccess: false,
      );
    }
  }

  Future<ApiResponse> createService(ServiceCreationRequestBody body) async {
    setBusy(true);
    try {
      await _api.createService(body);
      setBusy(false);
      return ApiResponse(message: 'success', statusCode: 1, isSuccess: true);
    } catch (e) {
      print(e);
      setBusy(false);
      return ApiResponse(
        message: e.toString(),
        statusCode: 0,
        isSuccess: false,
      );
    }
  }

  @override
  Future getServiceCategories() async {
    try {
      setBusy(true);
      Response response = await _api.getServiceCategories();
      ServiceCategoriesModel model =
          ServiceCategoriesModel.fromJson(response.data);
      _serviceCategoryData = model.data;
      // print(response);
      setBusy(false);
      return response;
    } catch (e) {
      debugPrint('$e');
    }
  }

  Future getMyService(String businessId) async {
    try {
      setBusy(true);
      Response response = await _api.getMyServices(businessId);
      ServicesListModel model = ServicesListModel.fromJson(response.data);
      _services = model.data!.list;
      print(model.data!.list!.length);
      setBusy(false);
      return response;
    } catch (e) {
      setBusy(false);
      debugPrint('$e');
    }
  }

  @override
  Future getVendorServiceDetails(String categoryId) {
    // TODO: implement getVendorServiceDetails
    throw UnimplementedError();
  }

  Future<ApiResponse> submitComplaint(ReviewBodyJson body) async {
    try {
      setBusy(true);
      await _api.writeReview(body);
      setBusy(false);
      return ApiResponse(
        message: 'Your feedback has been posted',
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      print(e);
      return ApiResponse(
        message: 'Something went wrong',
        statusCode: 0,
        isSuccess: true,
      );
    }
  }

  Future<ApiResponse> writeReview(ReviewBodyJson body) async {
    try {
      setBusy(true);
      await _api.writeReview(body);
      print('here');
      print(body.toJson());
      setBusy(false);
      return ApiResponse(
        message: 'Your feedback has been posted',
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      print('c is $e');
      return ApiResponse(
        message: e.toString(),
        statusCode: 0,
        isSuccess: false,
      );
    }
  }
}
