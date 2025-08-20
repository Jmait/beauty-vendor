import 'package:flutter/material.dart';

abstract class AuthApiAbsctract {
  Future signup(SignupRequestBody bogy);
  Future login(LoginRequestBody body);
  Future emailExist(String? email);
  Future userActivities(String status);
  Future profile();
  Future deleteProfile();
}

class SignupRequestBody {
  String? email;
  String? password;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? deviceId;
  String type = 'USER';
  SignupRequestBody({
    this.deviceId,
    this.email,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.password,
    this.type = 'USER',
  });
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['firstName'] = firstName;
    data['phoneNumber'] = phoneNumber;
    data['lastName'] = lastName;
    data['password'] = password;
    data['email'] = email;
    data['deviceId'] = deviceId;
    data['type'] = type;
    return data;
  }
}

class BusinessSetupRequestBody {
  String? businessName;
  String? website;
  List<String>? serviceCategoryIds;
  String? phoneNumber;
  Map<String, dynamic>? address;
  List<BusinessAvailability>? availability;
  BusinessSetupRequestBody(
      {this.address,
      this.phoneNumber,
      this.businessName,
      this.serviceCategoryIds,
      this.website,
      this.availability});
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['businessName'] = businessName;
    data['serviceCategoryIds'] = serviceCategoryIds;
    data['address'] = address;
    data['businessWebsite'] = website;
    data['availability'] = availability!.map((e) => e.toJson()).toList();
    return data;
  }
}

class BusinessAvailability {
  String? dayOfTheWeek;
  TimeOfDay from;
  TimeOfDay to;
  bool? isOn;
  final now = DateTime.now();
  BusinessAvailability(
    this.dayOfTheWeek,
    this.from,
    this.to,
    this.isOn,
  );
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['dayOfTheWeek'] = dayOfTheWeek;
    data['from'] =
        '${DateTime(now.year, now.month, now.day, from.hour, from.minute).toIso8601String()}Z';
    data['to'] =
        '${DateTime(now.year, now.month, now.day, to.hour, to.minute).toIso8601String()}Z';
    data['isOn'] = isOn;
    return data;
  }
}

class LoginRequestBody {
  String? email;
  String? password;
  LoginRequestBody({this.email, this.password});
  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }
}

class CodeRequestVerification {
  String? codeToken;
  String? code;
  String? email;
  CodeRequestVerification({
    this.code,
    this.codeToken,
    this.email,
  });
}

class EditProfileBody {
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? image;
  String? notificationId;
  EditProfileBody({
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.image,
    this.notificationId,
  });
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'image': image,
      'phoneNumber': phoneNumber,
      'notificationId': notificationId
    };
  }
}

class ChangePasswordBody {
  String? oldPassword;
  String? newPassword;
  ChangePasswordBody(this.newPassword, this.oldPassword);
  Map<String, dynamic> toJson() {
    return {
      'oldPassword': oldPassword,
      'newPassword': newPassword,
    };
  }
}
