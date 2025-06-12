class ActivitiesModel {
  int? statusCode;
  String? message;
  Data? data;

  ActivitiesModel({this.statusCode, this.message, this.data});

  ActivitiesModel.fromJson(Map<String, dynamic> json) {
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
  List<ActivitiesList>? list;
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
      list = <ActivitiesList>[];
      json['list'].forEach((v) {
        list!.add(new ActivitiesList.fromJson(v));
      });
    }
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    noOfPages = json['noOfPages'];
    nextPage = json['nextPage'];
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
    data['nextPage'] = this.nextPage;
    return data;
  }
}

class ActivitiesList {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? servicesId;
  String? startTime;
  String? endTime;
  String? status;
  Business? business;
  User? user;
  Service? service;

  ActivitiesList(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.servicesId,
      this.startTime,
      this.endTime,
      this.status,
      this.business,
      this.user,
      this.service});

  ActivitiesList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    servicesId = json['servicesId'];
    startTime = json['startTime'];
    endTime = json['endTime'];
    status = json['status'];
    business = json['business'] != null
        ? new Business.fromJson(json['business'])
        : null;
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    service =
        json['service'] != null ? new Service.fromJson(json['service']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['servicesId'] = this.servicesId;
    data['startTime'] = this.startTime;
    data['endTime'] = this.endTime;
    data['status'] = this.status;
    if (this.business != null) {
      data['business'] = this.business!.toJson();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.service != null) {
      data['service'] = this.service!.toJson();
    }
    return data;
  }
}

class Business {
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
  bool? verified;
  bool? isEnabled;
  int? bookingCount;
  int? totalReview;
  String? sponsoredExpDate;
  bool? isSponsored;

  Business(
      {this.id,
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
      this.verified,
      this.isEnabled,
      this.bookingCount,
      this.totalReview,
      this.sponsoredExpDate,
      this.isSponsored});

  Business.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    name = json['name'];
    imagePath = json['imagePath'];
    websiteUrl = json['websiteUrl'];
    serviceCategoryIds = json['serviceCategoryIds'].cast<String>();
    address1 = json['address1'];
    address2 = json['address2'];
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
    verified = json['verified'];
    isEnabled = json['isEnabled'];
    bookingCount = json['bookingCount'];
    totalReview = json['totalReview'];
    sponsoredExpDate = json['sponsoredExpDate'];
    isSponsored = json['isSponsored'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['name'] = this.name;
    data['imagePath'] = this.imagePath;
    data['websiteUrl'] = this.websiteUrl;
    data['serviceCategoryIds'] = this.serviceCategoryIds;
    data['address1'] = this.address1;
    data['address2'] = this.address2;
    if (this.location1 != null) {
      data['location1'] = this.location1!.toJson();
    }
    // data['location2'] = this.location2;
    if (this.availability != null) {
      data['availability'] = this.availability!.map((v) => v.toJson()).toList();
    }
    data['medias'] = this.medias;
    data['verified'] = this.verified;
    data['isEnabled'] = this.isEnabled;
    data['bookingCount'] = this.bookingCount;
    data['totalReview'] = this.totalReview;
    data['sponsoredExpDate'] = this.sponsoredExpDate;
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

class User {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? firstName;
  String? lastName;
  String? email;
  String? password;
  String? phoneNumber;
  String? type;
  bool? verified;
  String? status;
  String? deviceId;
  String? image;

  User(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.firstName,
      this.lastName,
      this.email,
      this.password,
      this.phoneNumber,
      this.type,
      this.verified,
      this.status,
      this.deviceId,
      this.image});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    password = json['password'];
    phoneNumber = json['phoneNumber'];
    type = json['type'];
    verified = json['verified'];
    status = json['status'];
    deviceId = json['deviceId'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['email'] = this.email;
    data['password'] = this.password;
    data['phoneNumber'] = this.phoneNumber;
    data['type'] = this.type;
    data['verified'] = this.verified;
    data['status'] = this.status;
    data['deviceId'] = this.deviceId;
    data['image'] = this.image;
    return data;
  }
}

class Service {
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

  Service(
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

  Service.fromJson(Map<String, dynamic> json) {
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
