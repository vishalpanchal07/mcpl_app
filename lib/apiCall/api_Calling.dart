import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mcpl/common/constant.dart';
import 'package:mcpl/model/addImage_Model.dart';
import 'package:mcpl/model/attendance_Model.dart';
import 'package:mcpl/model/changePassword_Model.dart';
import 'package:mcpl/model/dashBoard_Model.dart';
import 'package:mcpl/model/getprofile_Model.dart';
import 'package:mcpl/model/userLogin_Model.dart';
import 'package:http/http.dart' as http;
import 'package:mcpl/model/userprofile_Model.dart';

class ApiCalling {
  // DateTime? Date;
  // TextEditingController DateController = TextEditingController();
  // Utils _utils = Utils();
  DateTime? date;
  Future<LoginModel> loginResponse(String UserName, String Password) async {
    var response = await http.post(Uri.parse(Constant.LoginURL),
        body: json.encode({
          "UserName": UserName,
          "Password": Password,
          "DeviceToken": "1",
          "DeviceType": 1,
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("loginResponse: ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = LoginModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = LoginModel.fromJson(body);
        return user;
      } else {
        throw Exception('User Not Login');
      }
    }
  }

  Future<ChangePasswordModel> changePasswordResponse(
      String OldPassword, String NewPassword, String ConfirmPassword) async {
    try {
      var response = await http.post(Uri.parse(Constant.ChangePasswordURL),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
            'OldPassword': OldPassword,
            'NewPassword': NewPassword,
            'ConfirmPassword': ConfirmPassword
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("changePasswordResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ChangePasswordModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ChangePasswordModel.fromJson(body);
          return user;
        } else {
          throw Exception('Password not changed');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Password  not changed Data : $e');
    }
  }

  Future<AttendanceModel> attendanceResponse() async {
    // final userType = GetStorage().read("UserType"); // "1", "2", "3", or "4"
    // print("userType => $userType");
    // String? userId;
    // if (userType == "1") {
    //   userId =
    //       "0"; // Admin (UserTypeEnum.Admin = 1) sees all leads, UserId omitted or null
    // } else {
    //   userId = GetStorage()
    //       .read("UserID")
    //       .toString(); // ProjectManager, SiteIncharge, User
    // }
    var response = await http.post(Uri.parse(Constant.AttendanceURL),
        body: json.encode({
          "UserID": GetStorage().read("UserID"),
          "Lat": GetStorage().read('lat'),
          "Long": GetStorage().read('long'),
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("AttendanceResponse: ${response.body}");
      print("DashBoard request_params_attendance: ${json.encode({
        "UserID": GetStorage().read("UserID"),
            "Lat": GetStorage().read('lat'),
            "Long": GetStorage().read('long'),
          })}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AttendanceModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AttendanceModel.fromJson(body);
        return user;
      } else {
        throw Exception('Attendance Fail ');
      }
    }
  }

  Future<DashBoardModel> dashboardResponse() async {
    // final userType = GetStorage().read("UserType"); // "1", "2", "3", or "4"
    // print("userType => $userType");
    // String? userId;
    // if (userType == "1") {
    //   userId =
    //       "0"; // Admin (UserTypeEnum.Admin = 1) sees all leads, UserId omitted or null
    // } else {
    //   userId = GetStorage()
    //       .read("UserID")
    //       .toString(); // ProjectManager, SiteIncharge, User
    // }
    var response = await http.post(Uri.parse(Constant.DashboardURL),
        body: json.encode({
           "UserID":GetStorage().read("UserID"),
        }),
        headers: {
          'Content-Type': 'application/json'
        }).timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("DashboardResponse: ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DashBoardModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DashBoardModel.fromJson(body);
        return user;
      } else {
        throw Exception('DashboardModel Data Fail ');
      }
    }
  }

  Future<UserProfileModel> updateProfileResponse(
      String UserName,
      String MobileNo,
      String Email,
      String Designation,
      String UserInitiate,
      String FirstName,
      String LastName) async {
    try {
      var response = await http.post(Uri.parse(Constant.UpdateProfileURL),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
            'UserName': UserName,
            'MobileNo': MobileNo,
            'Email': Email,
            'Designation': Designation,
            'UserInitiate': UserInitiate,
            'FirstName': FirstName,
            'LastName': LastName,
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("userProfiledResponse: ${response.body}");
        print("profile_request_params: ${json.encode({
              'UserID': GetStorage().read('UserID'),
              'UserName': UserName,
              'MobileNo': MobileNo,
              'Email': Email,
              'Designation': Designation,
              'UserInitiate': UserInitiate,
              'FirstName': FirstName,
              'LastName': LastName,
            })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = UserProfileModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = UserProfileModel.fromJson(body);
          return user;
        } else {
          throw Exception('Profile not changed');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Profile not changed : $e');
    }
  }

  Future<GetProfileModel> getProfileResponse() async {
    try {
      var response = await http.post(Uri.parse(Constant.GetProfileURL),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
          }),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("userProfiledResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetProfileModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetProfileModel.fromJson(body);
          return user;
        } else {
          throw Exception('Get Profile Data wrong');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Get Profile Data : $e');
    }
  }

  Future<ImageModel> userProfileImage(File? data) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var response = await http.post(
          Uri.parse(
              "${Constant.ProfileImageUploadURL}/${GetStorage().read('UserID')}"),
          headers: headers,
          body: binaryImage);

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = ImageModel.fromJson(body);
        print("response + $body");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ImageModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
