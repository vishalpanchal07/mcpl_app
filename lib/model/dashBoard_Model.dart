class DashBoardModel {
  Data? data;
  String? message;
  int? status;

  DashBoardModel({this.data, this.message, this.status});

  DashBoardModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'] ?? "";
    status = json['status'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  Attendance? attendance;

  Data({this.attendance});

  Data.fromJson(Map<String, dynamic> json) {
    attendance = json['Attendance'] != null
        ? new Attendance.fromJson(json['Attendance'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.attendance != null) {
      data['Attendance'] = this.attendance!.toJson();
    }
    return data;
  }
}

class Attendance {
  String? endTime;
  String? starTime;
  String? totalAttendance;

  Attendance({this.endTime, this.starTime, this.totalAttendance});

  Attendance.fromJson(Map<String, dynamic> json) {
    endTime = json['EndTime'] ?? "";
    starTime = json['StarTime'] ?? "";
    totalAttendance = json['TotalAttendance'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['EndTime'] = this.endTime;
    data['StarTime'] = this.starTime;
    data['TotalAttendance'] = this.totalAttendance;
    return data;
  }
}
