class OutGoingMessageBody {
  String? senderId;
  String? receiverId;
  String? message;
  String? messageType;
  OutGoingMessageBody({
    this.receiverId,
    this.senderId,
    this.messageType,
    this.message,
  });

  Map<String, dynamic> toJson() {
    return {
      'senderId': senderId,
      'receiverId': receiverId,
      'messageType': messageType,
      'senderType': 'BUSINESS',
      'message': message
    };
  }
}

class ChatPageNavigationData {
  String? receiverName;
  String? receiverId;
  String? senderId;
  ChatPageNavigationData({
    this.receiverId,
    this.receiverName,
    this.senderId,
  });
}

class BookingSuccessPageNavDate {
  String? date;
  String? providerName;
  String? serviceProviderId;
  BookingSuccessPageNavDate({
    this.date,
    this.providerName,
    this.serviceProviderId,
  });
}

class MessagesExchangeModel {
  int? statusCode;
  String? message;
  Data? data;

  MessagesExchangeModel({this.statusCode, this.message, this.data});

  MessagesExchangeModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }
}

class Data {
  List<ChatData>? list;

  Data({this.list});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <ChatData>[];
      json['list'].forEach((v) {
        list!.add(new ChatData.fromJson(v));
      });
    }
  }
}

class ChatData {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? message;
  bool? readReceipt;
  String? messageType;
  List<String>? attachment;
  String? sender;

  ChatData(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.message,
      this.readReceipt,
      this.messageType,
      this.attachment,
      this.sender});

  ChatData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    message = json['message'];
    readReceipt = json['readReceipt'];
    messageType = json['messageType'];
    attachment = json['attachment'].cast<String>();
    sender = json['senderId'];
  }
}

class Sender {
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

  Sender(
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

  Sender.fromJson(Map<String, dynamic> json) {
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

class IncomingChat {
  Chat? chat;

  IncomingChat({this.chat});

  IncomingChat.fromJson(Map<String, dynamic> json) {
    chat = json['chat'] != null ? new Chat.fromJson(json['chat']) : null;
  }
}

class Chat {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? message;
  String? sender;
  bool? isRead;

  Chat({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.message,
    this.sender,
    this.isRead,
  });

  Chat.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    message = json['message'];
    sender = json['sender'];
    isRead = json['isRead'];
  }
}
