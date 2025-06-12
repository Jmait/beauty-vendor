class ChatContactCardModel {
  int? statusCode;
  String? message;
  ContactListData? data;

  ChatContactCardModel({this.statusCode, this.message, this.data});

  ChatContactCardModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null
        ? new ContactListData.fromJson(json['data'])
        : null;
  }
}

class ContactListData {
  List<ContactData>? list;
  int? page;
  int? limit;
  int? total;
  int? noOfPages;
  String? nextPage;
  ContactListData.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <ContactData>[];
      json['list'].forEach((v) {
        list!.add(new ContactData.fromJson(v));
      });
    }
  }
}

class ContactData {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? message;
  String? sender;
  bool? isRead;
  User1? user1;
  User1? user2;

  ContactData(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.message,
      this.sender,
      this.isRead,
      this.user1,
      this.user2});

  ContactData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    message = json['message'];
    sender = json['sender'];
    isRead = json['isRead'];
    user1 = json['user'] != null ? new User1.fromJson(json['user']) : null;
    user2 = json['user'] != null ? new User1.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['message'] = this.message;
    data['sender'] = this.sender;
    data['isRead'] = this.isRead;
    if (this.user1 != null) {
      data['user1'] = this.user1!.toJson();
    }
    if (this.user2 != null) {
      data['user2'] = this.user2!.toJson();
    }
    return data;
  }
}

class User1 {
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

  User1(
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
      this.image});

  User1.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    print(id);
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
    return data;
  }
}
