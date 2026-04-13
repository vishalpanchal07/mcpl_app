import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mcpl/common/app_font_size.dart';
import 'package:mcpl/common/appcolor_Screen.dart';

class displayLoader extends StatelessWidget {
  const displayLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        height: Get.height,
        alignment: Alignment.center,
        width: Get.width,
        child: Container(
          width: Get.width / 3,
          height: Get.width / 3,
          padding: EdgeInsets.all(Get.width / 30),
          decoration: BoxDecoration(
              color: AppColors.liteblue,
              borderRadius: BorderRadius.circular(5)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                  child: CircularProgressIndicator(
                color: AppColors.white,
              )),
              SizedBox(
                height: Get.width / 20,
              ),
              Text('Loading...',
                  style: TextStyle(
                      fontSize: Get.width / AppFontsSize.appRegularTextSize,
                      color: AppColors.white,
                      fontFamily: 'Inter'))
            ],
          ),
        ),
      ),
    );
  }
}
