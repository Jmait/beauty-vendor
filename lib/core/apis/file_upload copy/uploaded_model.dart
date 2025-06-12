class FileUploadedModel {
  int? statusCode;
  String? message;
  List<Data>? data;

  FileUploadedModel({this.statusCode, this.message, this.data});

  FileUploadedModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? filePath;
  String? fileUrl;

  Data({this.filePath, this.fileUrl});

  Data.fromJson(Map<String, dynamic> json) {
    filePath = json['filePath'];
    fileUrl = json['fileUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['filePath'] = this.filePath;
    data['fileUrl'] = this.fileUrl;
    return data;
  }
}
