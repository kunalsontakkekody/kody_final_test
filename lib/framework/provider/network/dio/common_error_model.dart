import 'dart:convert';

CommonErrorModel commonErrorModelFromJson(String str) {
  try {
    final data = json.decode(str == 'null' || str.isEmpty ? '{}' : str);
    return CommonErrorModel.fromJson(data);
  } catch (e) {
    return CommonErrorModel();
  }
}

class CommonErrorModel<T> {
  CommonErrorModel({this.message, this.errorMessage, this.data, this.status});

  String? message;
  String? errorMessage;
  dynamic data;
  int? status;

  factory CommonErrorModel.fromJson(Map<String, dynamic> json) =>
      CommonErrorModel(
        message: json['message'],
        errorMessage: json['error'],
        data: json['data'],
        status: json['status'] ?? 0,
      );
}
