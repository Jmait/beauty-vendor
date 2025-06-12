import 'package:beauty_connect_vendor/core/network/network_request.dart';
import 'package:dio/dio.dart';

class AnalyticsApi {
  final NetworkProvider _networkProvider = NetworkProvider();
  Future getDashboardStats(String businessId) async {
    Response response = await _networkProvider.call(
      '/analysis/$businessId/dashboard-stat',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future revenueStats(String businessId) async {
    Response response = await _networkProvider.call(
      '/analysis/$businessId/revenue/2024',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future bookingsStats(String businessId) async {
    Response response = await _networkProvider.call(
      '/analysis/$businessId/booking/2024',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future ratingsStats(String businessId) async {
    Response response = await _networkProvider.call(
      '/analysis/$businessId/rating/2024',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future viewsStats(String businessId) async {
    Response response = await _networkProvider.call(
      '/analysis/$businessId/viewer/2024',
      RequestMethod.get,
      true,
    );
    return response;
  }
}
