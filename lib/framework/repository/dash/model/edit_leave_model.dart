class EditLeaveModel {
  EditBothDates? bothDates;
  String? leaveReason;
  DateTime? startDate;
  DateTime? endDate;
  String? uuid;
  String? leaveType;

  EditLeaveModel({
    this.bothDates,
    this.leaveReason,
    this.startDate,
    this.endDate,
    this.uuid,
    this.leaveType,
  });

  factory EditLeaveModel.fromJson(Map<String, dynamic> json) => EditLeaveModel(
    bothDates: json["bothDates"] == null
        ? null
        : EditBothDates.fromJson(json["bothDates"]),
    leaveReason: json["leaveReason"],
    startDate: json["startDate"] == null
        ? null
        : DateTime.parse(json["startDate"]),
    endDate: json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
    uuid: json["uuid"],
    leaveType: json["leaveType"],
  );

  Map<String, dynamic> toJson() => {
    "bothDates": bothDates?.toJson(),
    "leaveReason": leaveReason,
    "startDate": startDate?.toIso8601String(),
    "endDate": endDate?.toIso8601String(),
    "uuid": uuid,
    "leaveType": leaveType,
  };
}

class EditBothDates {
  DateTime? from;
  DateTime? to;

  EditBothDates({this.from, this.to});

  factory EditBothDates.fromJson(Map<String, dynamic> json) => EditBothDates(
    from: json["from"] == null ? null : DateTime.parse(json["from"]),
    to: json["to"] == null ? null : DateTime.parse(json["to"]),
  );

  Map<String, dynamic> toJson() => {
    "from":
        "${from!.year.toString().padLeft(4, '0')}-${from!.month.toString().padLeft(2, '0')}-${from!.day.toString().padLeft(2, '0')}",
    "to":
        "${to!.year.toString().padLeft(4, '0')}-${to!.month.toString().padLeft(2, '0')}-${to!.day.toString().padLeft(2, '0')}",
  };
}
