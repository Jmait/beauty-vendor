class MyServicesListModel {
  int? statusCode;
  String? message;
  List<MyServiceByCategories>? categories;

  MyServicesListModel({this.statusCode, this.message, this.categories});

  MyServicesListModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      categories = <MyServiceByCategories>[];
      json['data'].forEach((v) {
        categories!.add(new MyServiceByCategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    if (this.categories != null) {
      data['data'] = this.categories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MyServiceByCategories {
  String? categoryId;
  String? categoryName;
  String? imagePath;
  bool? enable;
  String? createdAt;
  String? updatedAt;
  List<Services>? services;

  MyServiceByCategories(
      {this.categoryId,
      this.categoryName,
      this.imagePath,
      this.enable,
      this.createdAt,
      this.updatedAt,
      this.services});

  MyServiceByCategories.fromJson(Map<String, dynamic> json) {
    categoryId = json['categoryId'];
    categoryName = json['categoryName'];
    imagePath = json['imagePath'];
    enable = json['enable'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['services'] != null) {
      services = <Services>[];
      json['services'].forEach((v) {
        services!.add(new Services.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['categoryId'] = this.categoryId;
    data['categoryName'] = this.categoryName;
    data['imagePath'] = this.imagePath;
    data['enable'] = this.enable;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.services != null) {
      data['services'] = this.services!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Services {
  String? id;
  String? name;
  String? serviceAvailability;
  int? duration;
  String? priceType;
  int? price;
  int? numberOfSpecialist;
  int? depositPercentage;
  String? createdAt;
  String? updatedAt;

  Services(
      {this.id,
      this.name,
      this.serviceAvailability,
      this.duration,
      this.priceType,
      this.price,
      this.numberOfSpecialist,
      this.depositPercentage,
      this.createdAt,
      this.updatedAt});

  Services.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    serviceAvailability = json['serviceAvailability'];
    duration = json['duration'];
    priceType = json['priceType'];
    price = json['price'];
    numberOfSpecialist = json['numberOfSpecialist'];
    depositPercentage = json['depositPercentage'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['serviceAvailability'] = this.serviceAvailability;
    data['duration'] = this.duration;
    data['priceType'] = this.priceType;
    data['price'] = this.price;
    data['numberOfSpecialist'] = this.numberOfSpecialist;
    data['depositPercentage'] = this.depositPercentage;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
