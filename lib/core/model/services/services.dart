class ServicesModel {
  int? statusCode;
  String? message;
  Data? data;

  ServicesModel({this.statusCode, this.message, this.data});

  ServicesModel.fromJson(Map<String, dynamic> json) {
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
  List<ServiceList>? list;
  String? page;
  String? limit;
  int? total;
  int? noOfPages;

  Data({this.list, this.page, this.limit, this.total, this.noOfPages});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <ServiceList>[];
      json['list'].forEach((v) {
        list!.add(ServiceList.fromJson(v));
      });
    }
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    noOfPages = json['noOfPages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.list != null) {
      data['list'] = this.list!.map((v) => v.toJson()).toList();
    }
    data['page'] = this.page;
    data['limit'] = this.limit;
    data['total'] = this.total;
    data['noOfPages'] = this.noOfPages;
    return data;
  }
}

class ServiceList {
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
  Business? business;

  ServiceList(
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
      this.depositPercentage,
      this.business});

  ServiceList.fromJson(Map<String, dynamic> json) {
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
    business = json['business'] != null
        ? new Business.fromJson(json['business'])
        : null;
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
    if (this.business != null) {
      data['business'] = this.business!.toJson();
    }
    return data;
  }
}

class Business {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? name;
  List<String>? serviceCategoryIds;
  String? address1;
  Location1? location1;
  List<Availability>? availability;

  bool? verified;
  bool? isEnabled;
  int? bookingCount;
  int? totalReview;
  bool? isSponsored;

  Business(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.name,
      this.serviceCategoryIds,
      this.address1,
      this.location1,
      this.availability,
      this.verified,
      this.isEnabled,
      this.bookingCount,
      this.totalReview,
      this.isSponsored});

  Business.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    name = json['name'];
    serviceCategoryIds = json['serviceCategoryIds'].cast<String>();
    address1 = json['address1'];
    location1 = json['location1'] != null
        ? new Location1.fromJson(json['location1'])
        : null;
    if (json['availability'] != null) {
      availability = <Availability>[];
      json['availability'].forEach((v) {
        availability!.add(new Availability.fromJson(v));
      });
    }

    verified = json['verified'];
    isEnabled = json['isEnabled'];
    bookingCount = json['bookingCount'];
    totalReview = json['totalReview'];
    isSponsored = json['isSponsored'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['name'] = this.name;
    data['serviceCategoryIds'] = this.serviceCategoryIds;
    data['address1'] = this.address1;
    if (this.location1 != null) {
      data['location1'] = this.location1!.toJson();
    }
    if (this.availability != null) {
      data['availability'] = this.availability!.map((v) => v.toJson()).toList();
    }
    data['verified'] = this.verified;
    data['isEnabled'] = this.isEnabled;
    data['bookingCount'] = this.bookingCount;
    data['totalReview'] = this.totalReview;
    data['isSponsored'] = this.isSponsored;
    return data;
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



