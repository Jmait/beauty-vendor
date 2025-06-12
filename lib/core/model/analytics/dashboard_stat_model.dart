class DashboardStatModel {
  int? statusCode;
  String? message;
  Data? data;

  DashboardStatModel({this.statusCode, this.message, this.data});

  DashboardStatModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? totalViews;
  int? totalBooking;
  int? averageRating;
  int? totalRevenue;

  Data(
      {this.totalViews,
      this.totalBooking,
      this.averageRating,
      this.totalRevenue});

  Data.fromJson(Map<String, dynamic> json) {
    totalViews = json['totalViews'];
    totalBooking = json['totalBooking'];
    averageRating = json['averageRating'];
    totalRevenue = json['totalRevenue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalViews'] = this.totalViews;
    data['totalBooking'] = this.totalBooking;
    data['averageRating'] = this.averageRating;
    data['totalRevenue'] = this.totalRevenue;
    return data;
  }
}

class AnalyticsChartModel {
  int? statusCode;
  String? message;
  ChartData? data;

  AnalyticsChartModel({this.statusCode, this.message, this.data});

  AnalyticsChartModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? ChartData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class ChartData {
  int? highest;
  ChartMonthData? data;
  int? total;

  ChartData({this.highest, this.data, this.total});

  ChartData.fromJson(Map<String, dynamic> json) {
    highest = json['highest'];
    data = json['data'] != null ? ChartMonthData.fromJson(json['data']) : null;
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['highest'] = this.highest;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['total'] = this.total;
    return data;
  }
}

class ChartMonthData {
  int? january01;
  int? february01;
  int? march01;
  int? april01;
  int? may01;
  int? june01;
  int? july01;
  int? august01;
  int? september01;
  int? october01;
  int? november01;
  int? december01;

  ChartMonthData(
      {this.january01,
      this.february01,
      this.march01,
      this.april01,
      this.may01,
      this.june01,
      this.july01,
      this.august01,
      this.september01,
      this.october01,
      this.november01,
      this.december01});

  ChartMonthData.fromJson(Map<String, dynamic> json) {
    january01 = json['January 01'];
    february01 = json['February 01'];
    march01 = json['March 01'];
    april01 = json['April 01'];
    may01 = json['May 01'];
    june01 = json['June 01'];
    july01 = json['July 01'];
    august01 = json['August 01'];
    september01 = json['September 01'];
    october01 = json['October 01'];
    november01 = json['November 01'];
    december01 = json['December 01'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['January 01'] = this.january01;
    data['February 01'] = this.february01;
    data['March 01'] = this.march01;
    data['April 01'] = this.april01;
    data['May 01'] = this.may01;
    data['June 01'] = this.june01;
    data['July 01'] = this.july01;
    data['August 01'] = this.august01;
    data['September 01'] = this.september01;
    data['October 01'] = this.october01;
    data['November 01'] = this.november01;
    data['December 01'] = this.december01;
    return data;
  }
}
