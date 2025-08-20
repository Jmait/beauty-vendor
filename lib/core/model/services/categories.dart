class ServiceCategoriesModel {
  int? statusCode;
  String? message;
  List<ServiceCategoryApiData>? data;

  ServiceCategoriesModel({this.statusCode, this.message, this.data});

  ServiceCategoriesModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ServiceCategoryApiData>[];
      json['data'].forEach((v) {
        data!.add(new ServiceCategoryApiData.fromJson(v));
      });
    }
  }
}

class ServiceCategoryApiData {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? service;
  String? imagePath;
  bool? enable;

  ServiceCategoryApiData(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.service,
      this.imagePath,
      this.enable});

  ServiceCategoryApiData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    service = json['service'];
    imagePath = json['imagePath'];
    enable = json['enable'];
  }
}

class ServicesListModel {
  int? statusCode;
  String? message;
  Data? data;

  ServicesListModel({this.statusCode, this.message, this.data});

  ServicesListModel.fromJson(Map<String, dynamic> json) {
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
  List<Service>? list;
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
      list = <Service>[];
      json['list'].forEach((v) {
        list!.add(new Service.fromJson(v));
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


