import 'package:beauty_connect_vendor/core/network/network_request.dart';
import 'package:dio/dio.dart';

class ReviewApi {
  final NetworkProvider _networkProvider = NetworkProvider();
  Future getBusinessReviews(String businessId) async {
    try {
      Response response = await _networkProvider.call(
        '/review?page=1&limit=100&businessId=$businessId',
        RequestMethod.get,
        true,
      );
      return response;
    } catch (e) {}
  }

  Future getMyReviews(String userId) async {
    try {
      Response response = await _networkProvider.call(
        '/review?page=1&limit=100&businessId=$userId',
        RequestMethod.get,
        true,
      );
      return response;
    } catch (e) {}
  }

  Future sendFeedback(String? type, int rate, String? message) async {
    Response response = await _networkProvider.call(
      '/feedback',
      RequestMethod.post,
      true,
      data: {
        'type': type,
        'rate': rate,
        'review': message,
      },
    );
    return response;
  }
}
