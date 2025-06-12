class ReviewModel {
  int? statusCode;
  String? message;
  Data? data;

  ReviewModel({this.statusCode, this.message, this.data});

  ReviewModel.fromJson(Map<String, dynamic> json) {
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
  List<ReviewList>? list;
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
      list = <ReviewList>[];
      json['list'].forEach((v) {
        list!.add(ReviewList.fromJson(v));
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

class Appointment {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? status;
  User? user;
  Business? business;

  Appointment(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.status,
      this.user,
      this.business});

  Appointment.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    status = json['status'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    business = json['business'] != null
        ? new Business.fromJson(json['business'])
        : null;
  }
}

class ReviewList {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? bookingId;
  int? rate;
  String? message;
  Appointment? appointment;

  ReviewList(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.bookingId,
      this.rate,
      this.message,
      this.appointment});

  ReviewList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    bookingId = json['bookingId'];
    rate = json['rate'];
    message = json['message'];
    appointment = json['appointment'] != null
        ? new Appointment.fromJson(json['appointment'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['bookingId'] = this.bookingId;
    data['rate'] = this.rate;
    data['message'] = this.message;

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
  String? image;
  bool? verified;
  String? status;
  String? deviceId;

  User(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.firstName,
      this.lastName,
      this.image,
      this.email,
      this.password,
      this.phoneNumber,
      this.type,
      this.verified,
      this.status,
      this.deviceId});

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
    image = json['image'];
    deviceId = json['deviceId'];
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
    return data;
  }
}

class AwaitingReviewModel {
  int? statusCode;
  String? message;
  BodyData? data;

  AwaitingReviewModel({this.statusCode, this.message, this.data});

  AwaitingReviewModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? new BodyData.fromJson(json['data']) : null;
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

class BodyData {
  List<AwaitingReviewData>? list;
  String? page;
  String? limit;
  int? total;
  int? noOfPages;
  String? nextPage;

  BodyData(
      {this.list,
      this.page,
      this.limit,
      this.total,
      this.noOfPages,
      this.nextPage});

  BodyData.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <AwaitingReviewData>[];
      json['list'].forEach((v) {
        list!.add(new AwaitingReviewData.fromJson(v));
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

class AwaitingReviewData {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? status;
  Business? business;
  List<Bookings>? bookings;

  AwaitingReviewData(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.status,
      this.business,
      this.bookings});

  AwaitingReviewData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    status = json['status'];
    business = json['business'] != null
        ? new Business.fromJson(json['business'])
        : null;
    if (json['bookings'] != null) {
      bookings = <Bookings>[];
      json['bookings'].forEach((v) {
        bookings!.add(new Bookings.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['status'] = this.status;
    if (this.business != null) {
      data['business'] = this.business!.toJson();
    }
    if (this.bookings != null) {
      data['bookings'] = this.bookings!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Business {
  String? id;
  String? name;
  List<String>? imagePath;
  String? address1;
  bool? isSponsored;

  Business(
      {this.id, this.name, this.imagePath, this.address1, this.isSponsored});

  Business.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    imagePath = json['imagePath'].cast<String>();
    address1 = json['address1'];
    isSponsored = json['isSponsored'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['imagePath'] = this.imagePath;
    data['address1'] = this.address1;
    data['isSponsored'] = this.isSponsored;
    return data;
  }
}

class Bookings {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? startTime;
  String? endTime;
  String? status;

  Bookings(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.startTime,
      this.endTime,
      this.status});

  Bookings.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    startTime = json['startTime'];
    endTime = json['endTime'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['startTime'] = this.startTime;
    data['endTime'] = this.endTime;
    data['status'] = this.status;
    return data;
  }
}
