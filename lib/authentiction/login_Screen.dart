import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mcpl/common/app_font_size.dart';
import 'package:mcpl/common/appcolor_Screen.dart';
import 'package:mcpl/common/custom_loader.dart';
import 'package:mcpl/controller/userlogin_Controller.dart';

class Login_Screen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return Login_ScreenState();
  }
}

class Login_ScreenState extends State<Login_Screen> {
   UserLoginController _login_controller = Get.put(UserLoginController());
  bool _passwordVisible = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              height: Get.height,
              width: Get.width,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      "assets/images/login_bg.png",
                    ),
                    fit: BoxFit.fill),
              ),
            ),
            Center(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.all(Get.width / 20),
                      padding: EdgeInsets.all(Get.width / 14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(Get.width / 30),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Login",
                            style: TextStyle(
                                color: AppColors.black,
                                fontFamily: "roboto",
                                fontSize: Get.width /
                                    AppFontsSize.appTabHeaderTextSize),
                          ),
                          SizedBox(height: Get.width / 28),
                          Container(
                            child: TextFormField(
                              controller:
                              _login_controller.userNameController,
                              decoration: InputDecoration(
                                suffixIcon: Padding(
                                  padding:
                                  EdgeInsets.only(right: Get.width / 18),
                                  child: SizedBox(
                                    height: Get.width / 28,
                                    width: Get.width / 28,
                                    child: Icon(
                                      Icons.people_alt,
                                      color: AppColors.blue,
                                    ),
                                  ),
                                ),
                                hintText: 'User Name',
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
                                contentPadding:
                                EdgeInsets.all(Get.width / 20),
                                border: OutlineInputBorder(
                                    borderSide:
                                    BorderSide(color: AppColors.grey),
                                    borderRadius: BorderRadius.circular(
                                        Get.width / 28)),
                              ),
                            ),
                          ),
                          SizedBox(height: Get.width / 28),
                          TextFormField(
                            controller:
                            _login_controller.userPasswordController,
                            decoration: InputDecoration(
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    setState(() {
                                      _passwordVisible = !_passwordVisible;
                                    });
                                  });
                                },
                                child: Padding(
                                  padding:
                                  EdgeInsets.only(right: Get.width / 18),
                                  child: SizedBox(
                                      height: Get.width / 28,
                                      width: Get.width / 28,
                                      child: _passwordVisible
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
                              hintText: 'Password',
                              hintStyle: TextStyle(
                                  color: AppColors.grey,
                                  fontFamily: "roboto",
                                  fontSize: Get.width /
                                      AppFontsSize.appRegularTextSize),
                              contentPadding: EdgeInsets.all(Get.width / 20),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: AppColors.blue),
                                borderRadius:
                                BorderRadius.circular(Get.width / 28),
                              ),
                              border: OutlineInputBorder(
                                  borderSide:
                                  BorderSide(color: AppColors.grey),
                                  borderRadius:
                                  BorderRadius.circular(Get.width / 28)),
                            ),
                            obscureText: !_passwordVisible,
                          ),
                          SizedBox(height: Get.width / 28),
                          Container(
                            width: Get.width / 2,
                            decoration: BoxDecoration(
                              color: AppColors.orange,
                              borderRadius:
                              BorderRadius.circular(Get.width / 30),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                if (_login_controller
                                    .userNameController.text
                                    .trim()
                                    .isEmpty) {
                                  Get.snackbar(
                                      'Alert', 'Please enter User Name ',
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
                                        backgroundColor: AppColors.red);
                                } else if (_login_controller
                                    .userPasswordController.text
                                    .trim()
                                    .isEmpty) {
                                  Get.snackbar(
                                      'Alert', 'Please enter password',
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
                                      backgroundColor: AppColors.red);
                                } else {
                                  var connectivityResult =
                                  await (Connectivity()
                                      .checkConnectivity());
                                  if (connectivityResult ==
                                      ConnectivityResult.none) {
                                    Get.snackbar('Alert',
                                        'Please check your internet connection.',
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
                                        backgroundColor: AppColors.blue);
                                  } else {
                                    print("Sending Login Request:");
                                    print(
                                        "UserName: ${_login_controller.userNameController.text}");
                                    print(
                                        "Password: ${_login_controller.userPasswordController.text}");
                                    print("Status: '1'");

                                    _login_controller.userLoginCall(
                                      _login_controller
                                          .userNameController.text
                                          .toString(),
                                      _login_controller
                                          .userPasswordController.text
                                          .toString(),
                                    );
                                  }
                                }
                              },
                              child: Text(
                                "LOGIN",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontFamily: "roboto",
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Obx(() => _login_controller.isLoading.value
                ? displayLoader()
                : Container()),
          ],
        ),
      ),
    );
  }
}
