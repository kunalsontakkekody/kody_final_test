class AddLeaveModel {
  String? uuid;
  String? leaveType;
  BothDates? bothDates;
  String? leaveReason;
  DateTime? startDate;
  DateTime? endDate;

  AddLeaveModel({
    this.uuid,
    this.leaveType,
    this.bothDates,
    this.leaveReason,
    this.startDate,
    this.endDate,
  });

  factory AddLeaveModel.fromJson(Map<String, dynamic> json) => AddLeaveModel(
    leaveType: json["leaveType"],
    bothDates: json["bothDates"] == null
        ? null
        : BothDates.fromJson(json["bothDates"]),
    leaveReason: json["leaveReason"],
    startDate: json["startDate"] == null
        ? null
        : DateTime.parse(json["startDate"]),
    endDate: json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
    uuid: json["uuid"],
  );

  Map<String, dynamic> get toAddJson => {
    "leaveType": leaveType,
    "bothDates": bothDates?.toJson(),
    "leaveReason": leaveReason,
    "startDate": startDate?.toIso8601String(),
    "endDate": endDate?.toIso8601String(),
  };

  Map<String, dynamic> get toUpdateJson => {
    "leaveType": leaveType,
    "bothDates": bothDates?.toJson(),
    "leaveReason": leaveReason,
    "startDate": startDate?.toIso8601String(),
    "endDate": endDate?.toIso8601String(),
    "uuid": uuid,
  };
}

class BothDates {
  DateTime? from;

  BothDates({this.from});

  factory BothDates.fromJson(Map<String, dynamic> json) => BothDates(
    from: json["from"] == null ? null : DateTime.parse(json["from"]),
  );

  Map<String, dynamic> toJson() => {"from": from?.toIso8601String()};
}
