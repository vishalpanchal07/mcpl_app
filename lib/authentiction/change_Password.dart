import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mcpl/common/appcolor_Screen.dart';
import 'package:mcpl/controller/userlogin_Controller.dart';
import 'package:mcpl/ui/dashboard/dashboard_screen.dart';
import '../common/app_font_size.dart';
import '../common/custom_loader.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({Key? key}) : super(key: key);

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  UserLoginController _userLoginController = Get.put(UserLoginController());

  bool _PassWordVisible = false;
  bool _CpassWordVisible = false;
  bool _NpassWordVisible = false;

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: WillPopScope(
        onWillPop: () async {
          Get.offAll(DashBoardScreen());
          return false;
        },
        child: Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                Get.offAll(DashBoardScreen());
              },
            ),
            backgroundColor: AppColors.blue,
            shadowColor: Colors.transparent,
            title: Text(
              "Change Password",
              style: TextStyle(
                fontFamily: "roboto",
                fontWeight: FontWeight.w500,
                color: AppColors.white,
                fontSize: Get.width / AppFontsSize.appHeaderTextSize,
              ),
            ),
            iconTheme: IconThemeData(color: Colors.white),
          ),
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.all(Get.width / 28),
                      child: Column(
                        children: [
                          Container(
                            child: Image.asset(
                              'assets/images/change_password.png',
                              width: Get.width / 2,
                              height: Get.width / 2,
                            ),
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          Row(
                            children: [
                              Text(
                                "current Password",
                                style: TextStyle(
                                  fontFamily: "roboto",
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                  letterSpacing: 0.5,
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          TextFormField(
                            controller: currentPasswordController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.white,
                              hintText: 'Enter current passsword',
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    setState(() {
                                      _PassWordVisible = !_PassWordVisible;
                                    });
                                  });
                                },
                                child: Padding(
                                  padding:
                                  EdgeInsets.only(right: Get.width / 18),
                                  child: SizedBox(
                                      height: Get.width / 28,
                                      width: Get.width / 28,
                                      child: _PassWordVisible
                                          ? Icon(
                                        Icons.visibility_sharp,
                                        color: AppColors.blue,
                                      )
                                          : Icon(
                                        Icons.visibility_off,
                                        color: AppColors.blue,
                                      )),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                BorderSide(color: AppColors.blue),
                                borderRadius:
                                BorderRadius.circular(Get.width / 28),
                              ),
                              hintStyle: TextStyle(
                                  color: AppColors.grey,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize),
                              contentPadding: EdgeInsets.all(Get.width / 20),
                              border: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(color: AppColors.grey),
                                  borderRadius:
                                  BorderRadius.circular(Get.width / 28)),
                            ),
                            obscureText: !_PassWordVisible,
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          Row(
                            children: [
                              Text(
                                "New Password",
                                style: TextStyle(
                                  fontFamily: "roboto",
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                  letterSpacing: 0.5,
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          TextFormField(
                            controller: newPasswordController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.white,
                              hintText: 'Enter new passsword',
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    setState(() {
                                      _NpassWordVisible = !_NpassWordVisible;
                                    });
                                  });
                                },
                                child: Padding(
                                  padding:
                                  EdgeInsets.only(right: Get.width / 18),
                                  child: SizedBox(
                                      height: Get.width / 28,
                                      width: Get.width / 28,
                                      child: _NpassWordVisible
                                          ? Icon(
                                        Icons.visibility_sharp,
                                        color: AppColors.blue,
                                      )
                                          : Icon(
                                        Icons.visibility_off,
                                        color: AppColors.blue,
                                      )),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                BorderSide(color: AppColors.blue),
                                borderRadius:
                                BorderRadius.circular(Get.width / 28),
                              ),
                              hintStyle: TextStyle(
                                  color: AppColors.grey,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize),
                              contentPadding: EdgeInsets.all(Get.width / 20),
                              border: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(color: AppColors.grey),
                                  borderRadius:
                                  BorderRadius.circular(Get.width / 28)),
                            ),
                            obscureText: !_NpassWordVisible,
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          Row(
                            children: [
                              Text(
                                "Confirm Password",
                                style: TextStyle(
                                  fontFamily: "roboto",
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                  letterSpacing: 0.5,
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          TextFormField(
                            controller: confirmPassController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.white,
                              hintText: 'Enter confirm passsword',
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    setState(() {
                                      _CpassWordVisible = !_CpassWordVisible;
                                    });
                                  });
                                },
                                child: Padding(
                                  padding:
                                  EdgeInsets.only(right: Get.width / 18),
                                  child: SizedBox(
                                      height: Get.width / 28,
                                      width: Get.width / 28,
                                      child: _CpassWordVisible
                                          ? Icon(
                                        Icons.visibility_sharp,
                                        color: AppColors.blue,
                                      )
                                          : Icon(
                                        Icons.visibility_off,
                                        color: AppColors.blue,
                                      )),
                                ),
                              ),
                              hintStyle: TextStyle(
                                  color: AppColors.grey,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize),
                              contentPadding: EdgeInsets.all(Get.width / 20),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                BorderSide(color: AppColors.blue),
                                borderRadius:
                                BorderRadius.circular(Get.width / 28),
                              ),
                              border: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(color: AppColors.grey),
                                  borderRadius:
                                  BorderRadius.circular(Get.width / 28)),
                            ),
                            obscureText: !_CpassWordVisible,
                          ),
                          SizedBox(
                            height: Get.width / 28,
                          ),
                          Container(
                            width: Get.width / 1.2,
                            decoration: BoxDecoration(
                              color: AppColors.blue,
                              borderRadius:
                              BorderRadius.circular(Get.width / 30),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                if (currentPasswordController.text.isEmpty) {
                                  Get.snackbar('Alert', 'Please enter Password',
                                      colorText: AppColors.white,
                                      mainButton: TextButton(
                                        onPressed: () {
                                          Get.back();
                                        },
                                        child: Text(
                                          'Close',
                                          style: TextStyle(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      icon: Icon(Icons.notification_add,
                                          color: AppColors.white),
                                      backgroundColor: Colors.red);
                                } else if (newPasswordController.text.isEmpty) {
                                  Get.snackbar(
                                      'Alert', 'Please enter New Password',
                                      colorText: AppColors.white,
                                      mainButton: TextButton(
                                        onPressed: () {
                                          Get.back();
                                        },
                                        child: Text(
                                          'Close',
                                          style: TextStyle(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      icon: Icon(Icons.notification_add,
                                          color: AppColors.white),
                                      backgroundColor: Colors.red);
                                } else if (confirmPassController.text.isEmpty) {
                                  Get.snackbar(
                                      'Alert', 'Please enter Confirm Password',
                                      colorText: AppColors.white,
                                      mainButton: TextButton(
                                        onPressed: () {
                                          Get.back();
                                        },
                                        child: Text(
                                          'Close',
                                          style: TextStyle(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      icon: Icon(Icons.notification_add,
                                          color: AppColors.white),
                                      backgroundColor: Colors.red);
                                } else if (newPasswordController.text !=
                                    confirmPassController.text) {
                                  Get.snackbar('Alert',
                                      'Password and confirm password should be same',
                                      colorText: AppColors.white,
                                      mainButton: TextButton(
                                        onPressed: () {
                                          Get.back();
                                        },
                                        child: Text(
                                          'Close',
                                          style: TextStyle(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      icon: Icon(Icons.notification_add,
                                          color: AppColors.white),
                                      backgroundColor: Colors.red);
                                } else {
                                  var connectivityResult = await (Connectivity()
                                      .checkConnectivity());
                                  if (connectivityResult ==
                                      ConnectivityResult.none) {
                                    Get.snackbar('Alert',
                                        'Please check your internet connection.',
                                        mainButton: TextButton(
                                          onPressed: () {
                                            Get.back();
                                          },
                                          child: Text(
                                            'Close',
                                            style: TextStyle(
                                                color: AppColors.white,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        icon: Icon(Icons.notification_add,
                                            color: AppColors.white),
                                        colorText: AppColors.white,
                                        backgroundColor: Colors.red);
                                  } else {
                                    _userLoginController.ChangePasswordCall(
                                        currentPasswordController.text
                                            .toString(),
                                        newPasswordController.text.toString(),
                                        confirmPassController.text.toString());
                                  }
                                }
                              },
                              child: Text(
                                "Change Password",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Obx(() => _userLoginController.isLoading.value
                  ? displayLoader()
                  : Container()),
            ],
          ),
        ),
      ),
    );
  }
}
