import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mcpl/apiCall/api_Calling.dart';
import 'package:mcpl/common/appcolor_Screen.dart';
import 'package:mcpl/model/addImage_Model.dart';
import 'package:mcpl/model/changePassword_Model.dart';
import 'package:mcpl/model/getprofile_Model.dart';
import 'package:mcpl/model/userLogin_Model.dart';
import 'package:mcpl/model/user_profile_details_model.dart';
import 'package:mcpl/model/userprofile_Model.dart';
import 'package:mcpl/ui/dashboard/dashboard_screen.dart';

class UserLoginController extends GetxController {

  TextEditingController userPasswordController = TextEditingController();
  TextEditingController userNameController = TextEditingController();

  RxList<GetProfileModel> getUserProfileModel = <GetProfileModel>[].obs;
  late Future<GetProfileModel> getUserProfileObs;

  RxList<ImageModel> userProfileImageModel = <ImageModel>[].obs;
  late Future<ImageModel> userProfileImageObs;

  File? selectFile;
  String image = "";

  RxList<UserProfileModel> userProfileModel = <UserProfileModel>[].obs;
  late Future<UserProfileModel> userProfileObs;

  var isLoading = false.obs;
  var isLoading1 = false.obs;
  String? userID;
  String? userType;
  late Future<ChangePasswordModel> changePasswordObs;

  RxList<LoginModel> userLoginModel = <LoginModel>[].obs;
  late Future<LoginModel> userLoginObs;

  var Crby;

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  TextEditingController designationController = TextEditingController();
  TextEditingController userInitiateController = TextEditingController();

  void profileImageCall(
      File? data,
      ) {
    isLoading1(true);
    userProfileImageObs = ApiCalling().userProfileImage(data);
    userProfileImageObs.then((value) {
      userProfileImageModel.clear();

      userProfileImageModel.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {
        getUserProfileCall();
        Get.snackbar('Alert', "Data Updated SuccessFully",
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);
        Get.to(DashBoardScreen());
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      } else {
        Get.snackbar('Alert', "something wrong",
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void updateUserProfileCall(UserProfileDetailsModel userProfileDetailsModel) {
    isLoading1(true);
    userProfileObs = ApiCalling().updateProfileResponse(
        userProfileDetailsModel.UserName!,
        userProfileDetailsModel.MobileNo!,
        userProfileDetailsModel.Email!,
        userProfileDetailsModel.Designation!,
        userProfileDetailsModel.UserInitiate!,
        userProfileDetailsModel.FirstName!,
        userProfileDetailsModel.LastName!,

    );
    userProfileObs.then((value) {
      userProfileModel.clear();
      userProfileModel.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {
        if (selectFile != null) {
          profileImageCall(userProfileDetailsModel.SelectFile!);
        } else {
          getUserProfileCall();
          Get.snackbar('Alert', "Data Updated SuccessFully",
              mainButton: TextButton(
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  'Close',
                  style: TextStyle(
                      color: AppColors.white, fontWeight: FontWeight.bold),
                ),
              ),
              icon: Icon(Icons.notification_add, color: AppColors.white),
              colorText: AppColors.white,
              backgroundColor: Colors.green);
          Get.off(DashBoardScreen());
        }
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }

  void getUserProfileCall() {
    isLoading1(true);
    getUserProfileObs = ApiCalling().getProfileResponse();
    getUserProfileObs.then((value) {
      getUserProfileModel.clear();
      getUserProfileModel.add(value);
      isLoading1(false);
      update();
      if (value.status.toString() == "200") {
        firstnameController.text = value.data![0].firstName.toString();
        lastnameController.text  = value.data![0].lastName.toString();
       // userNameController.text  = value.data![0].userName.toString();
        emailController.text     = value.data![0].email.toString();
        mobileNoController.text  = value.data![0].mobileNo.toString();
        designationController.text = value.data![0].designation.toString();
        image = value.data![0].image.toString();
        GetStorage().write("image", image);
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }
  void userLoginCall(String UserName, String Password) {
    isLoading(true);
    userLoginObs = ApiCalling().loginResponse(UserName, Password);
    userLoginObs.then((value) {
      print("Raw API Response: ${value.toJson()}");
      userLoginModel.add(value);
      isLoading(false);
      update();
      if (value.status.toString() == "200") {
        userType = value.data?.first.userType;
        userID = value.data?.first.userId;
       // Crby = value.data?.first.firstName;

        GetStorage().write('UserID', userID);
        GetStorage().write('Crby', Crby);
        GetStorage().write('name', Crby);
        GetStorage().write('UserType', userType);

        // List<Map<String, dynamic>> siteList = [
        //   // {'id': 0, 'companyName': ''},
        //   ...value.data!.first.companyList!.map((site) => site.toJson()).toList(),
        // ];

       // List<Map<String, dynamic>> rightsList =
        // value.data!.rights!.map((right) => right.toJson()).toList();
        // List<Map<String, int>> iDList =
        // value.data!.iDs!.map((id) => {'id': id}).toList();

      //  GetStorage().write('Sites', siteList);
        // GetStorage().write('Rights', rightsList);
        // GetStorage().write('iDList', iDList);


        Get.offAll(DashBoardScreen());
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Close',
                style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: AppColors.green);
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Close',
                style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: AppColors.red);
      }
    }).catchError((error) {
      print("Login Error: $error");
      isLoading(false);
    });
  }
  // void userLoginCall(String UserName, String Password) {
  //   isLoading(true);
  //   userLoginObs = apiCalling().loginResponse(UserName, Password);
  //   userLoginObs.then((value) {
  //     userLoginModel.add(value);
  //     isLoading(false);
  //     update();
  //     if (value.status.toString() == "200") {
  //       userType = value.data?.first.userType; // e.g., "1" for Admin
  //       userID = value.data?.first.userId;
  //       Crby = value.data?.first.firstName;
  //
  //       GetStorage().write('UserID', userID);
  //       GetStorage().write('Crby', Crby);
  //       GetStorage().write('name', Crby);
  //       GetStorage().write('UserType', userType); // Store "1", "2", "3", or "4"
  //       print("Company List: ${value.data?.first.companyList?.map((site) => site.toJson()).toList()}");
  //       GetStorage().write('Sites', value.data?.first.companyList?.map((site) => site.toJson()).toList());
  //
  //
  //       Get.offAll(DashBoardScreen());
  //       Get.snackbar('Alert', value.message.toString(),
  //           mainButton: TextButton(
  //             onPressed: () => Get.back(),
  //             child: Text(
  //               'Close',
  //               style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           icon:  Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: AppColors.green);
  //     } else if (value.status.toString() == "201") {
  //       Get.snackbar('Alert', value.message.toString(),
  //           mainButton: TextButton(
  //             onPressed: () => Get.back(),
  //             child:  Text(
  //               'Close',
  //               style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           icon:  Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: AppColors.red);
  //     }
  //   });
  // }
  // void userLoginCall(String UserName, String Password) {
  //   isLoading(true);
  //   userLoginObs = apiCalling().loginResponse(UserName, Password);
  //   userLoginObs.then((value) {
  //     userLoginModel.add(value);
  //     isLoading(false);
  //     update();
  //     if (value.status.toString() == "200") {
  //       userType = value.data?.first.userType;
  //       userID = value.data?.first.userId;
  //       Crby = value.data?.first.firstName;
  //       // String userTypeDisplay;
  //       // switch (userType) {
  //       //   case "1":
  //       //     userTypeDisplay = "Admin";
  //       //     break;
  //       //   case "4":
  //       //     userTypeDisplay = "User";
  //       //     break;
  //       //   default:
  //       //     userTypeDisplay = "User";
  //       // // case "2":
  //       // //   userTypeDisplay = "ProjectManager";
  //       // //   break;
  //       // // case "3":
  //       // //   userTypeDisplay = "SiteIncharge";
  //       // //   break;
  //       // }
  //       GetStorage().write('UserID', userID);
  //       GetStorage().write('Crby', Crby);
  //       GetStorage().write('name', Crby);
  //       GetStorage().write('UserType', userType);
  //       Get.offAll(DashBoardScreen());
  //       Get.snackbar('Alert', value.message.toString(),
  //           mainButton: TextButton(
  //             onPressed: () {
  //               Get.back();
  //             },
  //             child: Text(
  //               'Close',
  //               style: TextStyle(
  //                   color: AppColors.white, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           icon: Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: AppColors.green);
  //     } else if (value.status.toString() == "201") {
  //       Get.snackbar('Alert', value.message.toString(),
  //           mainButton: TextButton(
  //             onPressed: () {
  //               Get.back();
  //             },
  //             child: Text(
  //               'Close',
  //               style: TextStyle(
  //                   color: AppColors.white, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           icon: Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: AppColors.red);
  //     }
  //   });
  // }
  void ChangePasswordCall(
      String OldPassword, String NewPassword, String ConfirmPassword) {
    isLoading(true);
    changePasswordObs = ApiCalling().changePasswordResponse(OldPassword, NewPassword, ConfirmPassword) ;
    changePasswordObs.then((value) {
      isLoading(false);
      update();
      if (value.status.toString() == '200') {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);
        Get.offAll(DashBoardScreen());
      } else {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
      }
    });
  }
}
