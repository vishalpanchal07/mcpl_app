// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:flutter/scheduler.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:mcpl/common/app_font_size.dart';
// import 'package:mcpl/common/appcolor_Screen.dart';
// import 'package:mcpl/common/custom_Drawer.dart';
// import 'package:mcpl/common/custom_loader.dart';
// import 'package:mcpl/common/utils_Screen.dart';
// import 'package:mcpl/controller/attendanceController.dart';
// import 'package:mcpl/controller/dashBoardController.dart';
// import 'package:mcpl/controller/timer_controller.dart';
//
// class DashBoardScreen extends StatefulWidget {
//   @override
//   _DashBoardScreenState createState() => _DashBoardScreenState();
// }
//
// class _DashBoardScreenState extends State<DashBoardScreen> {
//   AttendanceController _attendanceController = Get.put(AttendanceController());
//   DashBoardController _dashBoardController = Get.put(DashBoardController());
//   //LeadController leadController = Get.put(LeadController());
//
//   final TimerController timerController = Get.put(TimerController());
//
//   final RxBool isClockedIn = false.obs;
//   final RxBool isSwitchEnabled = true.obs;
//   RxString clockInTime = "00:00".obs;
//   RxString clockOutTime = "00:00".obs;
//   RxBool visit = false.obs;
//   var OutTime = "00:00";
//   var InTime = "00:00";
//
//   DateTime? lastCheckInDate;
//   DateTime currentDate = DateTime.now();
//
//   String switchStatus = "enabled";
//
//   Utils utils = Utils();
//   DateTime? _selected;
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     fetchLocation();
//     _selected = DateTime.now();
//     print("Lat1 + ${GetStorage().read('lat')}");
//     print("Long1 + ${GetStorage().read('long')}");
//     checkAndResetLastCheckInDate();
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   leadController.getLeadEntryListCall("1", "", widget.from == "dash" ? "${month}" : "",);
//     // },);
//     SchedulerBinding.instance.scheduleFrameCallback((_) {
//       _dashBoardController.dashboardCall();
//
//       //leadController.fetchTodayLeads();
//
//     });
//   }
//
//   Future<void> fetchLocation() async {
//     try {
//       print('Fetching location...');
//       Position position = await Geolocator.getCurrentPosition(
//         locationSettings: LocationSettings(
//           accuracy: LocationAccuracy.high,
//         ),
//       );
//
//       if (position != null) {
//         // Save latitude and longitude in storage.
//
//         print("lat +${position.latitude}");
//         print("long +${position.longitude}");
//         GetStorage().write("lat", position.latitude);
//         GetStorage().write("long", position.longitude);
//
//         // Move to the next screen immediately after fetching the location.
//         print('Location fetched. Moving to the next screen...');
//       } else {
//         print('Location data is null.');
//       }
//     } catch (e) {
//       // Handle any errors that occur during location retrieval.
//       print('Error fetching location: $e');
//     }
//   }
//
//   void checkAndResetLastCheckInDate() {
//     // Get the current date
//     if (lastCheckInDate == null || !isSameDay(lastCheckInDate!, currentDate)) {
//       // Reset lastCheckInDate if it's null or different from the current date
//       lastCheckInDate = currentDate;
//       // GetStorage().write("lastCheckInDate", lastCheckInDate);
//       if (GetStorage().read("lastClockOutDate") != currentDate) {
//         setState(() {
//           clockOutTime.value = "00:00";
//           clockInTime.value = "00:00";
//         });
//       }
//     }
//   }
//
//   bool isSameDay(DateTime date1, DateTime date2) {
//     return date1.year == date2.year &&
//         date1.month == date2.month &&
//         date1.day == date2.day;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       onPopInvokedWithResult: (didPop, result) => utils.showExitPopup(context),
//       child: Scaffold(
//         drawer: CustomDrawer(),
//         backgroundColor: AppColors.grey1,
//         appBar: AppBar(
//           backgroundColor: AppColors.blue,
//           centerTitle: true,
//           title: Text(
//             'Dashboard',
//             style: utils.subheading,
//           ),
//           iconTheme: IconThemeData(color: Colors.white),
//         ),
//         body: Column(
//           children: [
//             Expanded(
//               flex: 1,
//               child: Stack(
//                 children: [
//                   Obx(() {
//                     if (_dashBoardController.isLoading.value) {
//                       return displayLoader();
//                     } else {
//                       if (_dashBoardController.dashboardModel.isEmpty) {
//                         return Center(child: Text('No data'));
//                       } else {
//                         return ListView.builder(
//                           itemCount: _dashBoardController.dashboardModel.length,
//                           itemBuilder: (context, index) {
//                             var item =
//                                 _dashBoardController.dashboardModel[index];
//
//                             OutTime = item.data!.attendance!.endTime.toString();
//
//                             InTime = item.data!.attendance!.starTime.toString();
//
//                             // var over_DueLead_Followup = item
//                             //     .data!.overDueLeadFollowup!.overDueLeadFollowup;
//                             // var today_Lead = item.data!.todaysLead!.todaysLead;
//                             // var today_Lead_Followup = item
//                             //     .data!.todaysLeadFollowup!.todaysLeadFollowup;
//                             var totalAttendance = item
//                                 .data!.attendance!.totalAttendance
//                                 .toString();
//
//                             if (InTime.toString().isEmpty ||
//                                 OutTime.toString().isEmpty) {
//                               switchStatus =
//                                   "enabled"; // Enable the switch if OutTime is "00:00"
//                             } else {
//                               switchStatus =
//                                   "disabled"; // Disable the switch if OutTime is not "00:00"
//                             }
//
//                             return Column(
//                               children: [
//                                 Container(
//                                   margin: EdgeInsets.only(
//                                       left: Get.width / 20,
//                                       bottom: Get.width / 10,
//                                       top: Get.width / 18,
//                                       right: Get.width / 20),
//                                   child: Column(
//                                     children: [
//                                       Obx(
//                                         () => Container(
//                                           decoration: BoxDecoration(
//                                             color: AppColors.white,
//                                             borderRadius: BorderRadius.circular(
//                                                 Get.width / 15),
//                                           ),
//                                           width: Get.width / 1.1,
//                                           height: Get.width / 2.1,
//                                           padding: EdgeInsets.only(
//                                               left: Get.width / 28,
//                                               top: Get.width / 26,
//                                               bottom: Get.width / 26),
//                                           child: Column(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.start,
//                                             children: [
//                                               Row(
//                                                 children: [
//                                                   RichText(
//                                                     text: TextSpan(
//                                                       children: [
//                                                         TextSpan(
//                                                           text: 'Attendance',
//                                                           style: utils.text,
//                                                         ),
//                                                         TextSpan(
//                                                           text:
//                                                               '${InTime.toString().isEmpty || OutTime.toString().isEmpty ? ' In' : ' Out'}',
//                                                           style: TextStyle(
//                                                               color:
//                                                                   isClockedIn
//                                                                           .value
//                                                                       ? AppColors
//                                                                           .green
//                                                                       : Colors
//                                                                           .red,
//                                                               fontSize: Get
//                                                                       .width /
//                                                                   AppFontsSize
//                                                                       .appRegularTextSize,
//                                                               fontFamily:
//                                                                   "roboto",
//                                                               letterSpacing:
//                                                                   1.0 // Change to your desired colors
//                                                               ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                   SizedBox(
//                                                     width: Get.width / 4,
//                                                   ),
//                                                   Padding(
//                                                     padding: EdgeInsets.only(
//                                                         left: 28.0),
//                                                     child: Switch(
//                                                       value: switchStatus ==
//                                                           "enabled",
//                                                       onChanged: (value) {
//                                                         if (OutTime
//                                                                     .toString() !=
//                                                                 "00:00" &&
//                                                             InTime.toString() !=
//                                                                 "00:00" &&
//                                                             OutTime.toString()
//                                                                 .isNotEmpty) {
//                                                           return; // Do nothing if the switch is disabled
//                                                         }
//
//                                                         setState(() {
//                                                           _attendanceController
//                                                               .attendanceCall();
//
//                                                           if (InTime.toString()
//                                                                   .isEmpty ||
//                                                               OutTime.toString()
//                                                                   .isEmpty) {
//                                                             setState(() {
//                                                               switchStatus =
//                                                                   "disabled"; // Disable the switch
//                                                             });
//                                                             print(
//                                                                 'Switch Button is ON');
//                                                           } else {
//                                                             setState(() {
//                                                               switchStatus =
//                                                                   "enabled"; // Enable the switch
//                                                             });
//                                                             print(
//                                                                 'Switch Button is OFF');
//                                                           }
//
//                                                           if (OutTime
//                                                                   .toString() !=
//                                                               "00:00") {
//                                                             setState(() {
//                                                               switchStatus =
//                                                                   "disabled"; // Disable the switch
//                                                             });
//                                                           }
//                                                         });
//                                                       },
//                                                       activeTrackColor: InTime
//                                                                       .toString()
//                                                                   .isEmpty ||
//                                                               OutTime.toString()
//                                                                   .isEmpty
//                                                           ? AppColors.blue
//                                                           : Colors.grey,
//                                                     ),
//                                                   )
//                                                 ],
//                                               ),
//                                               Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment
//                                                         .spaceEvenly,
//                                                 children: [
//                                                   Column(
//                                                     children: [
//                                                       Row(
//                                                         children: [
//                                                           Image.asset(
//                                                             'assets/images/in_time.png',
//                                                             width:
//                                                                 Get.width / 12,
//                                                             height:
//                                                                 Get.width / 12,
//                                                           ),
//                                                           SizedBox(
//                                                             width:
//                                                                 Get.width / 85,
//                                                           ),
//                                                           Text(
//                                                             "In Time",
//                                                             style: utils.text,
//                                                           )
//                                                         ],
//                                                       ),
//                                                       Row(
//                                                         children: [
//                                                           SizedBox(
//                                                             width:
//                                                                 Get.width / 10,
//                                                           ),
//                                                           Text(
//                                                             textAlign: TextAlign
//                                                                 .center,
//                                                             InTime == "00:00" ||
//                                                                     InTime.toString()
//                                                                         .isEmpty
//                                                                 ? "00:00"
//                                                                 : "${InTime.toString()}",
//                                                             style: utils.text,
//                                                           )
//                                                         ],
//                                                       )
//                                                     ],
//                                                   ),
//
//                                                   Container(
//                                                     width: 0.9,
//                                                     height: Get.width / 4,
//                                                     color: Colors.black,
//                                                   ),
//                                                   Column(
//                                                     children: [
//                                                       Row(
//                                                         children: [
//                                                           Image.asset(
//                                                             'assets/images/out_time.png',
//                                                             width:
//                                                                 Get.width / 12,
//                                                             height:
//                                                                 Get.width / 12,
//                                                           ),
//                                                           SizedBox(
//                                                             width:
//                                                                 Get.width / 85,
//                                                           ),
//                                                           Text(
//                                                             "Out Time",
//                                                             style: utils.text,
//                                                           )
//                                                         ],
//                                                       ),
//                                                       Row(
//                                                         children: [
//                                                           SizedBox(
//                                                             width:
//                                                                 Get.width / 10,
//                                                           ),
//                                                           if (GetStorage().read(
//                                                                   "lastClockOutDate") !=
//                                                               currentDate)
//                                                             Text(
//                                                               OutTime == "00:00 " ||
//                                                                       OutTime.toString()
//                                                                           .isEmpty
//                                                                   ? "00:00"
//                                                                   : "${OutTime.toString()}",
//                                                               textAlign:
//                                                                   TextAlign
//                                                                       .center,
//                                                               style: utils.text,
//                                                             )
//                                                         ],
//                                                       )
//                                                     ],
//                                                   ),
//                                                   // Row(
//                                                   //   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                                                   //   children: [
//                                                   //     Icon(CupertinoIcons.time),
//                                                   //     SizedBox(
//                                                   //       width: Get.width / 80,
//                                                   //     ),
//                                                   //     Text(
//                                                   //       "Out Time",
//                                                   //       style: utils.text,
//                                                   //     ),
//                                                   //     if (GetStorage().read(
//                                                   //         "lastClockOutDate") !=
//                                                   //         currentDate)
//                                                   //       Text(
//                                                   //         OutTime == "00:00 " ||
//                                                   //             OutTime.toString()
//                                                   //                 .isEmpty
//                                                   //             ? "00:00"
//                                                   //             : "${OutTime.toString()}",
//                                                   //         textAlign:
//                                                   //         TextAlign.center,
//                                                   //         style: utils.text,
//                                                   //       ),
//                                                   //   ],
//                                                   // ),
//                                                   SizedBox(
//                                                     width: Get.width / 10,
//                                                   ),
//                                                 ],
//                                               )
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         height: Get.width / 10,
//                                       ),
//
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             );
//                           },
//                         );
//                       }
//                     }
//                   }),
//                   Obx(() => _dashBoardController.isLoading.value
//                       ? displayLoader()
//                       : Container()),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mcpl/common/app_font_size.dart';
import 'package:mcpl/common/appcolor_Screen.dart';
import 'package:mcpl/common/custom_Drawer.dart';
import 'package:mcpl/common/custom_loader.dart';
import 'package:mcpl/common/utils_Screen.dart';
import 'package:mcpl/controller/attendanceController.dart';
import 'package:mcpl/controller/dashBoardController.dart';
import 'package:mcpl/controller/timer_controller.dart';

class DashBoardScreen extends StatefulWidget {
  @override
  _DashBoardScreenState createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  AttendanceController _attendanceController = Get.put(AttendanceController());
  DashBoardController _dashBoardController = Get.put(DashBoardController());
  //LeadController leadController = Get.put(LeadController());

  final TimerController timerController = Get.put(TimerController());

  final RxBool isClockedIn = false.obs;
  final RxBool isSwitchEnabled = true.obs;
  RxString clockInTime = "00:00".obs;
  RxString clockOutTime = "00:00".obs;
  RxBool visit = false.obs;
  var OutTime = "00:00";
  var InTime = "00:00";

  DateTime? lastCheckInDate;
  DateTime currentDate = DateTime.now();

  String switchStatus = "enabled";
  bool _isProcessing = false; // Debounce flag

  Utils utils = Utils();
  DateTime? _selected;
  @override
  void initState() {
    super.initState();
    fetchLocation();
    _selected = DateTime.now();
    print("Lat1 + ${GetStorage().read('lat')}");
    print("Long1 + ${GetStorage().read('long')}");
    checkAndResetLastCheckInDate();
    SchedulerBinding.instance.scheduleFrameCallback((_) {
      _dashBoardController.dashboardCall();
      //leadController.fetchTodayLeads();
    });
  }

  Future<void> fetchLocation() async {
    try {
      print('Fetching location...');
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      if (position != null) {
        print("lat +${position.latitude}");
        print("long +${position.longitude}");
        GetStorage().write("lat", position.latitude);
        GetStorage().write("long", position.longitude);
        print('Location fetched. Moving to the next screen...');
      } else {
        print('Location data is null.');
      }
    } catch (e) {
      print('Error fetching location: $e');
    }
  }

  void checkAndResetLastCheckInDate() {
    if (lastCheckInDate == null || !isSameDay(lastCheckInDate!, currentDate)) {
      lastCheckInDate = currentDate;
      if (GetStorage().read("lastClockOutDate") != currentDate) {
        setState(() {
          clockOutTime.value = "00:00";
          clockInTime.value = "00:00";
        });
      }
    }
  }

  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) => utils.showExitPopup(context),
      child: Scaffold(
        drawer: CustomDrawer(),
        backgroundColor: AppColors.grey1,
        appBar: AppBar(
          backgroundColor: AppColors.blue,
          centerTitle: true,
          title: Text(
            'Dashboard',
            style: utils.subheading,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: Column(
          children: [
            Expanded(
              flex: 1,
              child: Stack(
                children: [
                  Obx(() {
                    if (_dashBoardController.isLoading.value) {
                      return displayLoader();
                    } else {
                      if (_dashBoardController.dashboardModel.isEmpty) {
                        return Center(child: Text('No data'));
                      } else {
                        return ListView.builder(
                          itemCount: _dashBoardController.dashboardModel.length,
                          itemBuilder: (context, index) {
                            var item =
                            _dashBoardController.dashboardModel[index];

                            OutTime = item.data!.attendance!.endTime.toString();
                            InTime = item.data!.attendance!.starTime.toString();

                            var totalAttendance = item
                                .data!.attendance!.totalAttendance
                                .toString();

                            if (InTime.toString().isEmpty ||
                                OutTime.toString().isEmpty) {
                              switchStatus = "enabled";
                            } else {
                              switchStatus = "disabled";
                            }

                            return Column(
                              children: [
                                Container(
                                  key: ValueKey(index), // Added unique key
                                  margin: EdgeInsets.only(
                                      left: Get.width / 20,
                                      bottom: Get.width / 10,
                                      top: Get.width / 18,
                                      right: Get.width / 20),
                                  child: Column(
                                    children: [
                                      Obx(
                                            () => Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.white,
                                            borderRadius: BorderRadius.circular(
                                                Get.width / 15),
                                          ),
                                          width: Get.width / 1.1,
                                          height: Get.width / 2.1,
                                          padding: EdgeInsets.only(
                                              left: Get.width / 28,
                                              top: Get.width / 26,
                                              bottom: Get.width / 26),
                                          child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: 'Attendance',
                                                          style: utils.text,
                                                        ),
                                                        TextSpan(
                                                          text:
                                                          '${InTime.toString().isEmpty || OutTime.toString().isEmpty ? ' In' : ' Out'}',
                                                          style: TextStyle(
                                                              color:
                                                              isClockedIn
                                                                  .value
                                                                  ? AppColors
                                                                  .green
                                                                  : Colors
                                                                  .red,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appRegularTextSize,
                                                              fontFamily:
                                                              "roboto",
                                                              letterSpacing:
                                                              1.0),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: Get.width / 4,
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 28.0),
                                                    child: Switch(
                                                      value: switchStatus ==
                                                          "enabled",
                                                      onChanged: (value) {
                                                        if (_isProcessing ||
                                                            OutTime
                                                                .toString() !=
                                                                "00:00" &&
                                                                InTime
                                                                    .toString() !=
                                                                    "00:00" &&
                                                                OutTime
                                                                    .toString()
                                                                    .isNotEmpty) {
                                                          return; // Do nothing if processing or switch is disabled
                                                        }

                                                        _isProcessing = true;
                                                        setState(() {
                                                          _attendanceController
                                                              .attendanceCall();

                                                          isClockedIn.value =
                                                              value;
                                                          print(value
                                                              ? 'Switch Button is ON'
                                                              : 'Switch Button is OFF');

                                                          if (InTime.toString()
                                                              .isEmpty ||
                                                              OutTime.toString()
                                                                  .isEmpty) {
                                                            switchStatus =
                                                            "disabled";
                                                          } else {
                                                            switchStatus =
                                                            "enabled";
                                                          }

                                                          if (OutTime
                                                              .toString() !=
                                                              "00:00") {
                                                            switchStatus =
                                                            "disabled";
                                                          }
                                                        });

                                                        // Reset debounce flag after delay
                                                        Future.delayed(
                                                            const Duration(
                                                                milliseconds:
                                                                500), () {
                                                          _isProcessing = false;
                                                        });
                                                      },
                                                      activeTrackColor: InTime
                                                          .toString()
                                                          .isEmpty ||
                                                          OutTime.toString()
                                                              .isEmpty
                                                          ? AppColors.blue
                                                          : Colors.grey,
                                                    ),
                                                  )
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment
                                                    .spaceEvenly,
                                                children: [
                                                  Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                            'assets/images/in_time.png',
                                                            width:
                                                            Get.width / 12,
                                                            height:
                                                            Get.width / 12,
                                                          ),
                                                          SizedBox(
                                                            width:
                                                            Get.width / 85,
                                                          ),
                                                          Text(
                                                            "In Time",
                                                            style: utils.text,
                                                          )
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          SizedBox(
                                                            width:
                                                            Get.width / 10,
                                                          ),
                                                          Text(
                                                            textAlign: TextAlign
                                                                .center,
                                                            InTime == "00:00" ||
                                                                InTime.toString()
                                                                    .isEmpty
                                                                ? "00:00"
                                                                : "${InTime.toString()}",
                                                            style: utils.text,
                                                          )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  Container(
                                                    width: 0.9,
                                                    height: Get.width / 4,
                                                    color: Colors.black,
                                                  ),
                                                  Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                            'assets/images/out_time.png',
                                                            width:
                                                            Get.width / 12,
                                                            height:
                                                            Get.width / 12,
                                                          ),
                                                          SizedBox(
                                                            width:
                                                            Get.width / 85,
                                                          ),
                                                          Text(
                                                            "Out Time",
                                                            style: utils.text,
                                                          )
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          SizedBox(
                                                            width:
                                                            Get.width / 10,
                                                          ),
                                                          if (GetStorage().read(
                                                              "lastClockOutDate") !=
                                                              currentDate)
                                                            Text(
                                                              OutTime == "00:00 " ||
                                                                  OutTime.toString()
                                                                      .isEmpty
                                                                  ? "00:00"
                                                                  : "${OutTime.toString()}",
                                                              textAlign:
                                                              TextAlign
                                                                  .center,
                                                              style: utils.text,
                                                            )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    width: Get.width / 10,
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: Get.width / 10,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      }
                    }
                  }),
                  Obx(() => _dashBoardController.isLoading.value
                      ? displayLoader()
                      : Container()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}