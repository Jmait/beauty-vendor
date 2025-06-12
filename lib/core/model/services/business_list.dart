class BusinessListingModel {
  int? statusCode;
  String? message;
  Data? data;

  BusinessListingModel({this.statusCode, this.message, this.data});

  BusinessListingModel.fromJson(Map<String, dynamic> json) {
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
  List<Businesses>? list;
  String? page;
  String? limit;
  int? total;
  int? noOfPages;
  int? nextPage;

  Data(
      {this.list,
      this.page,
      this.limit,
      this.total,
      this.noOfPages,
      this.nextPage});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <Businesses>[];
      json['list'].forEach((v) {
        list!.add(Businesses.fromJson(v));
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

class Businesses {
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
  Location1? location2;
  List<Availability>? availability;
  Map<String, dynamic>? medias;
  bool? isEnabled;
  int? bookingCount;
  int? totalReview;
  String? sponsoredExpDate;
  bool? isSponsored;

  Businesses(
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
      this.location2,
      this.availability,
      this.medias,
      this.isEnabled,
      this.bookingCount,
      this.totalReview,
      this.sponsoredExpDate,
      this.isSponsored});

  Businesses.fromJson(Map<String, dynamic> json) {
    verified = json['verified'];
    isEnable = json['isEnable'];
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
    location2 = json['location2'] != null
        ? new Location1.fromJson(json['location2'])
        : null;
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
    data['address1'] = this.address1;
    data['address2'] = this.address2;
    if (this.location1 != null) {
      data['location1'] = this.location1!.toJson();
    }
    if (this.location2 != null) {
      data['location2'] = this.location2!.toJson();
    }
    if (this.availability != null) {
      data['availability'] = this.availability!.map((v) => v.toJson()).toList();
    }
    data['medias'] = this.medias;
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

class SearchParams {
  String? searchTerms;
  String? place;
  String? categoryId;
  SearchParams({
    this.place,
    this.searchTerms,
    this.categoryId,
  });
}
