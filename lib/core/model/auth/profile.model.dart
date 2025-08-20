class BusinessProfileModel {
  int? statusCode;
  String? message;
  Data? data;

  BusinessProfileModel({this.statusCode, this.message, this.data});

  BusinessProfileModel.fromJson(Map<String, dynamic> json) {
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
  Business? business;

  Data(
      {this.id,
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
      this.business});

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
        ? new Business.fromJson(json['business'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['email'] = this.email;
    data['phoneNumber'] = this.phoneNumber;
    data['type'] = this.type;
    data['verified'] = this.verified;
    data['status'] = this.status;
    data['deviceId'] = this.deviceId;
    data['image'] = this.image;
    if (this.business != null) {
      data['business'] = this.business!.toJson();
    }
    return data;
  }
}

class Business {
  bool? verified;
  bool? isEnable;
  String? id;
  String? createdAt;
  String? updatedAt;
  String? name;
  List? imagePath;
  String? websiteUrl;
  List<String>? serviceCategoryIds;
  String? address;
  Location? location;
  List<Availability>? availability;

  Business(
      {this.verified,
      this.isEnable,
      this.id,
      this.createdAt,
      this.updatedAt,
      this.name,
      this.imagePath,
      this.websiteUrl,
      this.serviceCategoryIds,
      this.address,
      this.location,
      this.availability});

  Business.fromJson(Map<String, dynamic> json) {
    verified = json['verified'];
    isEnable = json['isEnable'];
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    name = json['name'];
    imagePath = json['imagePath'];
    websiteUrl = json['websiteUrl'];
    serviceCategoryIds = json['serviceCategoryIds'].cast<String>();
    address = json['address'];
    location = json['location'] != null
        ? new Location.fromJson(json['location'])
        : null;
    if (json['availability'] != null) {
      availability = <Availability>[];
      json['availability'].forEach((v) {
        availability!.add(new Availability.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['verified'] = this.verified;
    data['isEnable'] = this.isEnable;
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['name'] = this.name;
    data['imagePath'] = this.imagePath;
    data['websiteUrl'] = this.websiteUrl;
    data['serviceCategoryIds'] = this.serviceCategoryIds;
    data['address'] = this.address;
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    if (this.availability != null) {
      data['availability'] = this.availability!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Location {
  String? type;
  List<int>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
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
