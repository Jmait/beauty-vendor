import 'package:beauty_connect_vendor/core/apis/analytics/analytics_api.dart';
import 'package:beauty_connect_vendor/core/model/analytics/dashboard_stat_model.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/app_state.dart';
import 'package:dio/dio.dart';

enum CardName { bookings, views, revenue, ratings }

class AnalyticsViewModel extends BaseModel {
  final AnalyticsApi _apis = AnalyticsApi();
  DashboardStatModel? _dashBoardStat;
  DashboardStatModel? get dashBoardStat => _dashBoardStat;
  String _currentCard = CardName.views.name;

  String get currentCard => _currentCard;

  set setCurrentCard(CardName cardName) {
    _currentCard = cardName.name;
    print(currentCard);
    notifyListeners();
  }

  Future getDashboardStats(String? businessId) async {
    try {
      setBusy(true);
      Response response = await _apis.getDashboardStats('$globalBusinessId');
      DashboardStatModel? model = DashboardStatModel.fromJson(response.data);
      _dashBoardStat = model;
      setBusy(false);
    } catch (e) {
      setBusy(false);
    }
  }

  Future revenuneBarStats(String? businessId) async {
    try {
      setBusy(true);
      Response response = await _apis.revenueStats('$globalBusinessId');
      DashboardStatModel? model = DashboardStatModel.fromJson(response.data);
      _dashBoardStat = model;
      setBusy(false);
    } catch (e) {
      setBusy(false);
    }
  }

  Future ratingsBarStats(String? businessId) async {
    try {
      setBusy(true);
      Response response = await _apis.ratingsStats('$globalBusinessId');
      DashboardStatModel? model = DashboardStatModel.fromJson(response.data);
      _dashBoardStat = model;
      setBusy(false);
    } catch (e) {
      setBusy(false);
    }
  }
}

class AnalyticsApiVm extends BaseModel {
  final AnalyticsApi _apis = AnalyticsApi();
  DashboardStatModel? _dashBoardStat;
  DashboardStatModel? get dashBoardStat => _dashBoardStat;
  Future bookingBarStats(String? businessId) async {
    print('rendered');
    try {
      setBusy(true);
      Response response = await _apis.bookingsStats('$globalBusinessId');
      print(response);
      DashboardStatModel? model = DashboardStatModel.fromJson(response.data);
      _dashBoardStat = model;
      setBusy(false);
    } catch (e) {
      setBusy(false);
    }
  }

  AnalyticsChartModel? _chartModel;
  AnalyticsChartModel? get chartModel => _chartModel;
  Future viewsBarStats(String? businessId) async {
    try {
      setBusy(true);
      Response response = await _apis.viewsStats('$globalBusinessId');
      AnalyticsChartModel? model = AnalyticsChartModel.fromJson(response.data);
      _chartModel = model;
      setBusy(false);
    } catch (e) {
      setBusy(false);
    }
  }
}
