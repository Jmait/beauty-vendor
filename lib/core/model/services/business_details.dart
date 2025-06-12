class BusinessDetailsModel {
  int? statusCode;
  String? message;
  Data? data;

  BusinessDetailsModel({this.statusCode, this.message, this.data});

  BusinessDetailsModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }
}

class Data {
  bool? verified;
  bool? isEnable;
  String? id;
  String? createdAt;
  String? updatedAt;
  String? name;
  List<dynamic>? imagePath;
  String? websiteUrl;
  List<String>? serviceCategoryIds;
  String? address1;
  String? address2;
  Location1? location1;
  // String? location2;
  List<Availability>? availability;
  Map<String, dynamic>? medias;
  bool? isEnabled;
  int? bookingCount;
  int? totalReview;
  String? sponsoredExpDate;
  bool? isSponsored;
  List<ServiceCategory>? serviceCategory;

  Data(
      {this.verified,
      this.isEnable,
      this.id,
      this.createdAt,
      this.updatedAt,
      this.name,
      this.imagePath,
      this.websiteUrl,
      this.serviceCategoryIds,
      this.address1,
      this.address2,
      this.location1,
      // this.location2,
      this.availability,
      this.medias,
      this.isEnabled,
      this.bookingCount,
      this.totalReview,
      this.sponsoredExpDate,
      this.isSponsored,
      this.serviceCategory});

  Data.fromJson(Map<String, dynamic> json) {
    verified = json['verified'];
    isEnable = json['isEnable'];
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    name = json['name'];
    imagePath = json['imagePath'];
    websiteUrl = json['websiteUrl'];
    serviceCategoryIds = json['serviceCategoryIds'].cast<String>();
    address1 = json['address'];
    address2 = json['address'];
    location1 = json['location1'] != null
        ? new Location1.fromJson(json['location1'])
        : null;
    // location2 = json['location2'];
    if (json['availability'] != null) {
      availability = <Availability>[];
      json['availability'].forEach((v) {
        availability!.add(new Availability.fromJson(v));
      });
    }
    medias = json['medias'];
    isEnabled = json['isEnabled'];
    bookingCount = json['bookingCount'];
    totalReview = json['totalReview'];
    sponsoredExpDate = json['sponsoredExpDate'];
    isSponsored = json['isSponsored'];
    if (json['serviceCategory'] != null) {
      serviceCategory = <ServiceCategory>[];
      json['serviceCategory'].forEach((v) {
        serviceCategory!.add(new ServiceCategory.fromJson(v));
      });
    }
  }
}

class Location1 {
  String? type;
  List<num>? coordinates;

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

class ServiceCategory {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? service;
  String? imagePath;
  bool? enable;

  ServiceCategory(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.service,
      this.imagePath,
      this.enable});

  ServiceCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    service = json['service'];
    imagePath = json['imagePath'];
    enable = json['enable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['service'] = this.service;
    data['imagePath'] = this.imagePath;
    data['enable'] = this.enable;
    return data;
  }
}

class ServicesOrderJson {
  String? serviceName;
  String? serviceId;
  num? price;
  num? duration;
  String? timeSchedule;
  ServicesOrderJson({
    this.price,
    this.timeSchedule,
    this.serviceId,
    this.serviceName,
    this.duration,
  });
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ServicesOrderJson && other.serviceId == serviceId;
  }

  @override
  int get hashCode => serviceId.hashCode;
}

class BookingRequestBody {
  String? serviceId;
  String? date;
  BookingRequestBody({this.date, this.serviceId});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['date'] = date;
    data['serviceId'] = serviceId;
    return data;
  }
}
