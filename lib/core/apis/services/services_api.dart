import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/apis/services/services_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_request.dart';
import 'package:beauty_connect_vendor/src/screens/screens.dart';
import 'package:dio/dio.dart';

class ServicesApi implements ServicesAPiAbstract {
  final NetworkProvider _networkProvider = NetworkProvider();
  Future createService(ServiceCreationRequestBody body) async {
    Response response = await _networkProvider.call(
      '/service',
      RequestMethod.post,
      data: body.toJson(),
      true,
    );
    return response;
  }

  Future createBusiness(BusinessSetupRequestBody body) async {
    Response response = await _networkProvider.call(
      '/business/set-up',
      RequestMethod.post,
      true,
      data: body.toJson(),
    );

    return response;
  }

  @override
  Future getServiceByBusiness() {
    // TODO: implement getServiceByBusiness
    throw UnimplementedError();
  }

  Future getServiceForReviewOrComplain(String userId) async {
    Response response = await _networkProvider.call(
      '/appointments?page=1&limit=100&status=completed&userId=$userId',
      RequestMethod.get,
      true,
    );
    print(response);
    return response;
  }

  Future getMybusinessCategory({String? businessId}) async {
    Response response = await _networkProvider.call(
      '/business/$businessId',
      RequestMethod.get,
      true,
    );
    return response;
  }

  @override
  Future getMyServices(String businessId) async {
    print(businessId);
    Response response = await _networkProvider.call(
      '/services/$businessId/category',
      RequestMethod.get,
      true,
    );
    print(response);
    return response;
  }

  @override
  Future getServiceCategories() async {
    Response response = await _networkProvider.call(
      '/service-category',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future cancelBooking(String bookingId) async {
    Response response = await _networkProvider.call(
      '/booking/$bookingId',
      RequestMethod.delete,
      true,
    );
    return response;
  }

  Future getBusinessServiceByCategory(
      String? businessId, String? serviceCategoryId) async {
    Response response = await _networkProvider.call(
      '/service/?businessId=$businessId&page=1&limit=10&serviceCategoryId=$serviceCategoryId',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future getBusinessDetails(String? businessId) async {
    print(businessId);
    Response response = await _networkProvider.call(
      '/business/$businessId',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future updateBusinessImages(List<String> images, String? businessId) async {
    print(businessId);
    Response response = await _networkProvider.call(
      '/business/$businessId',
      RequestMethod.patch,
      data: {'image': images},
      true,
    );
    return response;
  }

  @override
  Future getVendorServiceDetails(String categoryId) {
    // TODO: implement getVendorServiceDetails
    throw UnimplementedError();
  }

  Future writeReview(ReviewBodyJson body) async {
    Response response = await _networkProvider.call(
      '/review',
      RequestMethod.post,
      data: body.toJson(),
      true,
    );

    return response;
  }
}

class ReviewBodyJson {
  String? appointmentId;
  String? type;
  String? message;
  double rate;
  ReviewBodyJson(
    this.appointmentId,
    this.type,
    this.message,
    this.rate,
  );
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['appointmentId'] = appointmentId;
    data['message'] = message;
    data['type'] = type;
    if (type == 'FEEDBACK') {
      data['rate'] = rate;
    }
    return data;
  }
}
