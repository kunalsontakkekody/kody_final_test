class SuccessLeaveRequest {
  int? pageNumber;
  List<LeaveRequestModel>? data;
  bool? hasNextPage;
  int? totalPages;
  bool? hasPreviousPage;
  String? message;
  int? totalCount;
  int? status;

  SuccessLeaveRequest({
    this.pageNumber,
    this.data,
    this.hasNextPage,
    this.totalPages,
    this.hasPreviousPage,
    this.message,
    this.totalCount,
    this.status,
  });

  factory SuccessLeaveRequest.fromJson(Map<String, dynamic> json) =>
      SuccessLeaveRequest(
        pageNumber: json["pageNumber"],
        data: json["data"] == null
            ? []
            : List<LeaveRequestModel>.from(
                json["data"]!.map((x) => LeaveRequestModel.fromJson(x)),
              ),
        hasNextPage: json["hasNextPage"],
        totalPages: json["totalPages"],
        hasPreviousPage: json["hasPreviousPage"],
        message: json["message"],
        totalCount: json["totalCount"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "pageNumber": pageNumber,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "hasNextPage": hasNextPage,
    "totalPages": totalPages,
    "hasPreviousPage": hasPreviousPage,
    "message": message,
    "totalCount": totalCount,
    "status": status,
  };
}

class LeaveRequestModel {
  String? uuid;
  String? leaveType;
  DateTime? startDate;
  DateTime? endDate;
  String? leaveReason;
  DateTime? createdAt;
  String? employeeUuid;
  String? employeeName;
  dynamic approverUuid;
  dynamic approverName;
  String? status;
  dynamic self;
  List<String>? nextStatus;
  dynamic rejectComment;
  dynamic hrApproverUuid;
  dynamic hrApproverName;

  LeaveRequestModel({
    this.uuid,
    this.leaveType,
    this.startDate,
    this.endDate,
    this.leaveReason,
    this.createdAt,
    this.employeeUuid,
    this.employeeName,
    this.approverUuid,
    this.approverName,
    this.status,
    this.self,
    this.nextStatus,
    this.rejectComment,
    this.hrApproverUuid,
    this.hrApproverName,
  });

  factory LeaveRequestModel.fromJson(Map<String, dynamic> json) =>
      LeaveRequestModel(
        uuid: json["uuid"],
        leaveType: json["leaveType"],
        startDate: json["startDate"] == null
            ? null
            : DateTime.parse(json["startDate"]),
        endDate: json["endDate"] == null
            ? null
            : DateTime.parse(json["endDate"]),
        leaveReason: json["leaveReason"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        employeeUuid: json["employeeUuid"],
        employeeName: json["employeeName"],
        approverUuid: json["approverUuid"],
        approverName: json["approverName"],
        status: json["status"],
        self: json["self"],
        nextStatus: json["nextStatus"] == null
            ? []
            : List<String>.from(json["nextStatus"]!.map((x) => x)),
        rejectComment: json["rejectComment"],
        hrApproverUuid: json["hrApproverUuid"],
        hrApproverName: json["hrApproverName"],
      );

  Map<String, dynamic> toJson() => {
    "uuid": uuid,
    "leaveType": leaveType,
    "startDate": startDate?.toIso8601String(),
    "endDate": endDate?.toIso8601String(),
    "leaveReason": leaveReason,
    "createdAt": createdAt?.toIso8601String(),
    "employeeUuid": employeeUuid,
    "employeeName": employeeName,
    "approverUuid": approverUuid,
    "approverName": approverName,
    "status": status,
    "self": self,
    "nextStatus": nextStatus == null
        ? []
        : List<dynamic>.from(nextStatus!.map((x) => x)),
    "rejectComment": rejectComment,
    "hrApproverUuid": hrApproverUuid,
    "hrApproverName": hrApproverName,
  };
}
