class SuccessLeaveAddModel {
  String? message;
  int? status;

  SuccessLeaveAddModel({this.message, this.status});

  factory SuccessLeaveAddModel.fromJson(Map<String, dynamic> json) =>
      SuccessLeaveAddModel(message: json["message"], status: json["status"]);

  Map<String, dynamic> toJson() => {"message": message, "status": status};
}
