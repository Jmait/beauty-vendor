class BusinessProfileModel {
  int? statusCode;
  String? message;
  Data? data;

  BusinessProfileModel({this.statusCode, this.message, this.data});

  BusinessProfileModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? type;
  bool? verified;
  String? status;
  String? deviceId;
  String? image;
  BusinessData? business;

  Data({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.type,
    this.verified,
    this.status,
    this.deviceId,
    this.image,
    this.business,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    type = json['type'];
    verified = json['verified'];
    status = json['status'];
    deviceId = json['deviceId'];
    image = json['image'];
    business = json['business'] != null
        ? BusinessData.fromJson(json['business'])
        : null;
  }
}

class BusinessData {
  bool? verified;
  bool? isEnabled;
  String? id;
  String? createdAt;
  String? updatedAt;
  String? name;
  List<String>? imagePath;
  String? websiteUrl;
  List<String>? serviceCategoryIds;
  String? address1;
  String? address2;
  Location? location1;
  String? location2;
  List<Availability>? availability;
  num? bookingCount;
  num? totalReview;
  String? sponsoredExpDate;
  bool? isSponsored;
  List<dynamic>? serviceCategory;
  BusinessData({
    this.verified,
    this.isEnabled,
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
    this.location2,
    this.availability,
    this.bookingCount,
    this.totalReview,
    this.sponsoredExpDate,
    this.isSponsored,
  });

  BusinessData.fromJson(Map<String, dynamic> json) {
    verified = json['verified'];
    isEnabled = json['isEnabled'];
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    name = json['name'];
    serviceCategoryIds =
        (json['serviceCategoryIds'] as List?)?.cast<String>() ?? [];
    imagePath = (json['imagePath'] as List?)?.cast<String>() ?? [];
    if (imagePath != null) {
      imagePath = List<String>.from(json['imagePath']);
    }
    if (serviceCategoryIds != null) {
      serviceCategoryIds = List<String>.from(json['serviceCategoryIds']);
      serviceCategory = List<String>.from(json['serviceCategoryIds']);
      print('category is ${serviceCategory!.length}');
    }
    websiteUrl = json['websiteUrl'];
    address1 = json['address'];
    address2 = json['address'];
    location1 =
        json['location1'] != null ? Location.fromJson(json['location1']) : null;
    location2 = json['location2'];
    availability = json['availability'] != null
        ? (json['availability'] as List)
            .map((e) => Availability.fromJson(e))
            .toList()
        : null;

    bookingCount = json['bookingCount'];
    totalReview = json['totalReview'];
    sponsoredExpDate = json['sponsoredExpDate'];
    isSponsored = json['isSponsored'];
  }
}

class Location {
  String? type;
  List<num>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = List<num>.from(json['coordinates']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['coordinates'] = coordinates;
    return data;
  }
}

class Availability {
  String? day;
  bool? isOn;
  String? closingTime;
  String? openingTime;

  Availability({
    this.day,
    this.isOn,
    this.closingTime,
    this.openingTime,
  });

  Availability.fromJson(Map<String, dynamic> json) {
    day = json['day'];
    isOn = json['isOn'];
    closingTime = json['closingTime'];
    openingTime = json['openingTime'];
  }
}
