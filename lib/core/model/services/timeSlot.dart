class TimeSlotModel {
  int? statusCode;
  String? message;
  List<String>? data;

  TimeSlotModel({this.statusCode, this.message, this.data});

  TimeSlotModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    data['data'] = this.data;
    return data;
  }
}
