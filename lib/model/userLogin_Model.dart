class LoginModel {
  String? role;
  List<Data>? data;
  String? message;
  int? status;

  LoginModel({this.role, this.data, this.message, this.status});

  LoginModel.fromJson(Map<String, dynamic> json) {
    role = json['Role'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Role'] = this.role;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  String? email;
  String? mobileNo;
  String? userId;
  String? userType;
  List<RoleList>? roleList;

  Data({this.email, this.mobileNo, this.userId, this.userType, this.roleList});

  Data.fromJson(Map<String, dynamic> json) {
    email = json['Email'];
    mobileNo = json['MobileNo'];
    userId = json['UserId'];
    userType = json['UserType'];
    if (json['roleList'] != null) {
      roleList = <RoleList>[];
      json['roleList'].forEach((v) {
        roleList!.add(new RoleList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Email'] = this.email;
    data['MobileNo'] = this.mobileNo;
    data['UserId'] = this.userId;
    data['UserType'] = this.userType;
    if (this.roleList != null) {
      data['roleList'] = this.roleList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RoleList {
  String? roleName;

  RoleList({this.roleName});

  RoleList.fromJson(Map<String, dynamic> json) {
    roleName = json['RoleName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['RoleName'] = this.roleName;
    return data;
  }
}
