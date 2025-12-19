class SuccessLoginModel {
  String? message;
  UserModel? data;
  int? status;

  SuccessLoginModel({this.message, this.data, this.status});

  factory SuccessLoginModel.fromJson(Map<String, dynamic> json) =>
      SuccessLoginModel(
        message: json["message"],
        data: json["data"] == null ? null : UserModel.fromJson(json["data"]),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "message": message,
    "data": data?.toJson(),
    "status": status,
  };
}

class UserModel {
  dynamic scope;
  String? uuid;
  String? name;
  String? message;
  int? status;
  String? entityUuid;
  int? entityId;
  String? entityType;
  String? email;
  String? contactNumber;
  String? profileImage;
  String? roleUuid;
  String? roleName;
  bool? isRoleDefault;
  String? companyUuid;
  String? companyName;
  String? branchUuid;
  String? branchName;
  bool? canChangePassword;
  dynamic emailVerified;
  dynamic contactVerified;
  bool? profileCompleted;
  bool? pendingAdminApproval;
  String? userUuid;
  bool? hasSchedulerAccess;
  DateTime? joiningDate;
  dynamic aesSecretKey;
  dynamic aesSalt;
  bool? apiEncryption;
  bool? videoEncryption;
  String? accessToken;
  String? tokenType;
  int? expiresIn;

  UserModel({
    this.scope,
    this.uuid,
    this.name,
    this.message,
    this.status,
    this.entityUuid,
    this.entityId,
    this.entityType,
    this.email,
    this.contactNumber,
    this.profileImage,
    this.roleUuid,
    this.roleName,
    this.isRoleDefault,
    this.companyUuid,
    this.companyName,
    this.branchUuid,
    this.branchName,
    this.canChangePassword,
    this.emailVerified,
    this.contactVerified,
    this.profileCompleted,
    this.pendingAdminApproval,
    this.userUuid,
    this.hasSchedulerAccess,
    this.joiningDate,
    this.aesSecretKey,
    this.aesSalt,
    this.apiEncryption,
    this.videoEncryption,
    this.accessToken,
    this.tokenType,
    this.expiresIn,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    scope: json["scope"],
    uuid: json["uuid"],
    name: json["name"],
    message: json["message"],
    status: json["status"],
    entityUuid: json["entityUuid"],
    entityId: json["entityId"],
    entityType: json["entityType"],
    email: json["email"],
    contactNumber: json["contactNumber"],
    profileImage: json["profileImage"],
    roleUuid: json["roleUuid"],
    roleName: json["roleName"],
    isRoleDefault: json["isRoleDefault"],
    companyUuid: json["companyUuid"],
    companyName: json["companyName"],
    branchUuid: json["branchUuid"],
    branchName: json["branchName"],
    canChangePassword: json["canChangePassword"],
    emailVerified: json["emailVerified"],
    contactVerified: json["contactVerified"],
    profileCompleted: json["profileCompleted"],
    pendingAdminApproval: json["pendingAdminApproval"],
    userUuid: json["userUuid"],
    hasSchedulerAccess: json["hasSchedulerAccess"],
    joiningDate: json["joiningDate"] == null
        ? null
        : DateTime.parse(json["joiningDate"]),
    aesSecretKey: json["aesSecretKey"],
    aesSalt: json["aesSalt"],
    apiEncryption: json["apiEncryption"],
    videoEncryption: json["videoEncryption"],
    accessToken: json["access_token"],
    tokenType: json["token_type"],
    expiresIn: json["expires_in"],
  );

  Map<String, dynamic> toJson() => {
    "scope": scope,
    "uuid": uuid,
    "name": name,
    "message": message,
    "status": status,
    "entityUuid": entityUuid,
    "entityId": entityId,
    "entityType": entityType,
    "email": email,
    "contactNumber": contactNumber,
    "profileImage": profileImage,
    "roleUuid": roleUuid,
    "roleName": roleName,
    "isRoleDefault": isRoleDefault,
    "companyUuid": companyUuid,
    "companyName": companyName,
    "branchUuid": branchUuid,
    "branchName": branchName,
    "canChangePassword": canChangePassword,
    "emailVerified": emailVerified,
    "contactVerified": contactVerified,
    "profileCompleted": profileCompleted,
    "pendingAdminApproval": pendingAdminApproval,
    "userUuid": userUuid,
    "hasSchedulerAccess": hasSchedulerAccess,
    "joiningDate": joiningDate?.toIso8601String(),
    "aesSecretKey": aesSecretKey,
    "aesSalt": aesSalt,
    "apiEncryption": apiEncryption,
    "videoEncryption": videoEncryption,
    "access_token": accessToken,
    "token_type": tokenType,
    "expires_in": expiresIn,
  };
}
