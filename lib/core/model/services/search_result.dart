class SearchResultModel {
  int? statusCode;
  String? message;
  Data? data;

  SearchResultModel({this.statusCode, this.message, this.data});

  SearchResultModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  List<SearchData>? list;
  String? page;
  String? limit;
  int? total;
  int? noOfPages;
  String? nextPage;

  Data(
      {this.list,
      this.page,
      this.limit,
      this.total,
      this.noOfPages,
      this.nextPage});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <SearchData>[];
      json['list'].forEach((v) {
        list!.add(new SearchData.fromJson(v));
      });
    }
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    noOfPages = json['noOfPages'];
    nextPage = json['nextPage'];
  }
}

class SearchData {
  String? id;

  String? name;
  List<String>? imagePath;

  String? address1;

  int? bookingCount;
  int? totalReview;

  List<SearchResultServices>? services;

  SearchData(
      {this.id,
      this.name,
      this.imagePath,
      this.address1,
      this.bookingCount,
      this.totalReview,
      this.services});

  SearchData.fromJson(Map<String, dynamic> json) {
    id = json['id'];

    name = json['name'];
    imagePath = json['imagePath'].cast<String>();

    address1 = json['address1'];

    bookingCount = json['bookingCount'];
    totalReview = json['totalReview'];

    if (json['services'] != null) {
      services = <SearchResultServices>[];
      json['services'].forEach((v) {
        services!.add(new SearchResultServices.fromJson(v));
      });
    }
  }
}

class Location1 {
  String? type;
  List<int>? coordinates;

  Location1({this.type, this.coordinates});

  Location1.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = json['coordinates'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['coordinates'] = this.coordinates;
    return data;
  }
}

class Availability {
  String? day;
  bool? isOn;
  String? closingTime;
  String? openingTime;

  Availability({this.day, this.isOn, this.closingTime, this.openingTime});

  Availability.fromJson(Map<String, dynamic> json) {
    day = json['day'];
    isOn = json['isOn'];
    closingTime = json['closingTime'];
    openingTime = json['openingTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['day'] = this.day;
    data['isOn'] = this.isOn;
    data['closingTime'] = this.closingTime;
    data['openingTime'] = this.openingTime;
    return data;
  }
}

class SearchResultServices {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? name;
  String? serviceCategoryId;
  String? serviceAvailability;
  int? duration;
  String? priceType;
  int? price;
  int? numberOfSpecialist;
  int? depositPercentage;

  SearchResultServices(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.name,
      this.serviceCategoryId,
      this.serviceAvailability,
      this.duration,
      this.priceType,
      this.price,
      this.numberOfSpecialist,
      this.depositPercentage});

  SearchResultServices.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    name = json['name'];
    serviceCategoryId = json['serviceCategoryId'];
    serviceAvailability = json['serviceAvailability'];
    duration = json['duration'];
    priceType = json['priceType'];
    price = json['price'];
    numberOfSpecialist = json['numberOfSpecialist'];
    depositPercentage = json['depositPercentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['name'] = this.name;
    data['serviceCategoryId'] = this.serviceCategoryId;
    data['serviceAvailability'] = this.serviceAvailability;
    data['duration'] = this.duration;
    data['priceType'] = this.priceType;
    data['price'] = this.price;
    data['numberOfSpecialist'] = this.numberOfSpecialist;
    data['depositPercentage'] = this.depositPercentage;
    return data;
  }
}
