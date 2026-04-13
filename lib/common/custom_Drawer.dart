import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mcpl/authentiction/change_Password.dart';
import 'package:mcpl/common/appcolor_Screen.dart';
import 'package:mcpl/common/utils_Screen.dart';
import 'package:mcpl/ui/dashboard/dashboard_screen.dart';
import 'package:mcpl/ui/userProfile/userProfile_Screen.dart';
import 'app_font_size.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
 // UserLoginController _userLoginController = Get.put(UserLoginController());
  Utils utils = Utils();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    SchedulerBinding.instance.scheduleFrameCallback((_) {
   //   _userLoginController.getUserProfileCall();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: ListTileTheme(
              textColor: Colors.black,
              iconColor: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                // padding: EdgeInsets.zero,
                children: [

                  // GetStorage().read("image") == "" ||
                  //         GetStorage().read("image") == null
                  //     ? GestureDetector(
                  //         onTap: () {
                  //           Get.to(UserProfileScreen());
                  //         },
                  //         child: Stack(
                  //           children: [
                  //             Container(
                  //               margin: EdgeInsets.only(top: Get.width / 20),
                  //               child: Image.asset(
                  //                 'assets/images/logo.png',
                  //                 height: Get.width / 3.5,
                  //               ),
                  //             ),
                  //             Positioned(
                  //               right: 0,
                  //               bottom: 0,
                  //               child: CircleAvatar(
                  //                 radius: 18.0,
                  //                 backgroundColor: AppColors.blue,
                  //                 child: Icon(
                  //                   size: Get.width / 22,
                  //                   Icons.edit,
                  //                   color: Colors.white,
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       )
                  //     : GestureDetector(
                  //         onTap: () {
                  //           // Navigate to the profile screen
                  //           Get.to(UserProfileScreen());
                  //         },
                  //         child: Stack(
                  //           children: [
                  //             CircleAvatar(
                  //               radius: 50.0,
                  //               backgroundImage: NetworkImage(
                  //                 GetStorage().read("image"),
                  //               ),
                  //             ),
                  //             Positioned(
                  //               right: 0,
                  //               bottom: 0,
                  //               child: CircleAvatar(
                  //                 radius: 18.0,
                  //                 backgroundColor: AppColors.blue,
                  //                 child: Icon(
                  //                   size: Get.width / 22,
                  //                   Icons.edit,
                  //                   color: Colors.white,
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  // SizedBox(
                  //   height: Get.width / 28,
                  // ),
                  // Container(
                  //   child: Text(
                  //     "${GetStorage().read('name')}",
                  //     textAlign: TextAlign.center,
                  //     style: TextStyle(
                  //         fontFamily: "roboto",
                  //         fontWeight: FontWeight.bold,
                  //         color: AppColors.black,
                  //         fontSize: Get.width / AppFontsSize.appHeaderTextSize),
                  //   ),
                  // ),
                  Container(
                      width: Get.width/2.5,
                      child: ClipOval(child: Image(image: AssetImage("assets/images/logo.png")))),
                  SizedBox(
                    height: Get.width / 28,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(DashBoardScreen());
                    },
                    child: Container(
                      decoration: BoxDecoration(color: AppColors.blue),
                      padding: EdgeInsets.all(Get.width / 35),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.home,
                            color: AppColors.white,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Home',
                            style: TextStyle(
                              color: AppColors.white,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(ChangePasswordScreen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.password,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Change Password',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(),
                  GestureDetector(
                    onTap: () {
                      utils.showLogOutDialog(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.logout,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'LogOut',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                              Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(),
                 // ExpansionTile(
                 //
                 //     title: Text("   Master",
                 //       style: TextStyle(
                 //         color: AppColors.black,
                 //         fontFamily: "roboto",
                 //         fontSize:
                 //         Get.width / AppFontsSize.appRegularTextSize,
                 //       ),
                 //     ),
                 // children: [
                 //   Divider(),
                 //   GestureDetector(
                 //     onTap: () {
                 //       Navigator.pop(context);
                 //       Get.to(Customer_List());
                 //     },
                 //     child: Container(
                 //       padding: EdgeInsets.all(Get.width / 45),
                 //       child: Row(
                 //         children: [
                 //           SizedBox(
                 //             width: Get.width / 28,
                 //           ),
                 //           Icon(
                 //             Icons.notes,
                 //             color: AppColors.black,
                 //           ),
                 //           SizedBox(
                 //             width: Get.width / 28,
                 //           ),
                 //           Text(
                 //             'Customer Master',
                 //             style: TextStyle(
                 //               color: AppColors.black,
                 //               fontFamily: "roboto",
                 //               fontSize:
                 //               Get.width / AppFontsSize.appRegularTextSize,
                 //             ),
                 //           ),
                 //         ],
                 //       ),
                 //     ),
                 //   ),
                 //   Divider(),
                 //   GestureDetector(
                 //     onTap: () {
                 //       Navigator.pop(context);
                 //       Get.to(SiteList_Screen());
                 //     },
                 //     child: Container(
                 //       padding: EdgeInsets.all(Get.width / 45),
                 //       child: Row(
                 //         children: [
                 //           SizedBox(
                 //             width: Get.width / 28,
                 //           ),
                 //           Icon(
                 //             Icons.workspaces,
                 //             color: AppColors.black,
                 //           ),
                 //           SizedBox(
                 //             width: Get.width / 28,
                 //           ),
                 //           Text(
                 //             'Site Master',
                 //             style: TextStyle(
                 //               color: AppColors.black,
                 //               fontFamily: "roboto",
                 //               fontSize:
                 //               Get.width / AppFontsSize.appRegularTextSize,
                 //             ),
                 //           ),
                 //         ],
                 //       ),
                 //     ),
                 //   ),
                 //   // Divider(),
                 //   // GestureDetector(
                 //   //   onTap: () {
                 //   //     Navigator.pop(context);
                 //   //     Get.to(ItemList_Screen());
                 //   //   },
                 //   //   child: Container(
                 //   //     padding: EdgeInsets.all(Get.width / 45),
                 //   //     child: Row(
                 //   //       children: [
                 //   //         SizedBox(
                 //   //           width: Get.width / 28,
                 //   //         ),
                 //   //         Icon(
                 //   //           Icons.add_shopping_cart,
                 //   //           color: AppColors.black,
                 //   //         ),
                 //   //         SizedBox(
                 //   //           width: Get.width / 28,
                 //   //         ),
                 //   //         Text(
                 //   //           'Item Master',
                 //   //           style: TextStyle(
                 //   //             color: AppColors.black,
                 //   //             fontFamily: "roboto",
                 //   //             fontSize:
                 //   //             Get.width / AppFontsSize.appRegularTextSize,
                 //   //           ),
                 //   //         ),
                 //   //       ],
                 //   //     ),
                 //   //   ),
                 //   // ),
                 //   // Divider(),
                 //
                 // ],
                 // ),
                 //  Divider(),
                 //  ExpansionTile(
                 //
                 //      title: Text("   Transaction",
                 //        style: TextStyle(
                 //          color: AppColors.black,
                 //          fontFamily: "roboto",
                 //          fontSize:
                 //          Get.width / AppFontsSize.appRegularTextSize,
                 //        ),
                 //      ),
                 //  children: [
                 //    Divider(),
                 //    GestureDetector(
                 //      onTap: () {
                 //        Navigator.pop(context);
                 //        Get.to(LeadScreen());
                 //      },
                 //      child: Container(
                 //        padding: EdgeInsets.all(Get.width / 45),
                 //        child: Row(
                 //          children: [
                 //            SizedBox(
                 //              width: Get.width / 28,
                 //            ),
                 //            Icon(
                 //              Icons.leaderboard,
                 //              color: AppColors.black,
                 //            ),
                 //            SizedBox(
                 //              width: Get.width / 28,
                 //            ),
                 //            Text(
                 //              'Lead Entry',
                 //              style: TextStyle(
                 //                color: AppColors.black,
                 //                fontFamily: "roboto",
                 //                fontSize:
                 //                Get.width / AppFontsSize.appRegularTextSize,
                 //              ),
                 //            ),
                 //          ],
                 //        ),
                 //      ),
                 //    ),
                 //    Divider(),
                 //    GestureDetector(
                 //      onTap: () {
                 //        Navigator.pop(context);
                 //        Get.to(StructureList_Screen());
                 //      },
                 //      child: Container(
                 //        padding: EdgeInsets.all(Get.width / 45),
                 //        child: Row(
                 //          children: [
                 //            SizedBox(
                 //              width: Get.width / 28,
                 //            ),
                 //            Icon(
                 //              Icons.home_work_outlined,
                 //              color: AppColors.black,
                 //            ),
                 //            SizedBox(
                 //              width: Get.width / 28,
                 //            ),
                 //            Text(
                 //              'Structure Master',
                 //              style: TextStyle(
                 //                color: AppColors.black,
                 //                fontFamily: "roboto",
                 //                fontSize:
                 //                Get.width / AppFontsSize.appRegularTextSize,
                 //              ),
                 //            ),
                 //          ],
                 //        ),
                 //      ),
                 //    ),
                 //  ],
                 //  ),
                 //  Divider(),
                 //  // Divider(
                 //  //   color: AppColors.grey,
                 //  //   thickness: 0.5,
                 //  // ),
                 //  // if (GetStorage().read("UserType") == "1")
                 //  //   GestureDetector(
                 //  //     onTap: () {
                 //  //       Navigator.pop(context);
                 //  //       Get.to(PendingRequirementScreen());
                 //  //     },
                 //  //     child: Container(
                 //  //       padding: EdgeInsets.all(Get.width / 45),
                 //  //       child: Row(
                 //  //         children: [
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Icon(
                 //  //             Icons.note_alt_rounded,
                 //  //             color: AppColors.black,
                 //  //           ),
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Text(
                 //  //             'Pending Requirements',
                 //  //             style: TextStyle(
                 //  //               color: AppColors.black,
                 //  //               fontFamily: "roboto",
                 //  //               fontSize:
                 //  //               Get.width / AppFontsSize.appRegularTextSize,
                 //  //             ),
                 //  //           ),
                 //  //         ],
                 //  //       ),
                 //  //     ),
                 //  //   ),
                 //  // if (GetStorage().read("UserType") == "1")
                 //  //   Divider(
                 //  //     color: AppColors.grey,
                 //  //     thickness: 0.5,
                 //  //   ),
                 //  // if (GetStorage().read("UserType") == "1")
                 //  //   GestureDetector(
                 //  //     onTap: () {
                 //  //       Navigator.pop(context);
                 //  //       Get.to(PendingExpenseScreen());
                 //  //     },
                 //  //     child: Container(
                 //  //       padding: EdgeInsets.all(Get.width / 45),
                 //  //       child: Row(
                 //  //         children: [
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Icon(
                 //  //             Icons.note_alt_rounded,
                 //  //             color: AppColors.black,
                 //  //           ),
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Text(
                 //  //             'Pending Expense',
                 //  //             style: TextStyle(
                 //  //               color: AppColors.black,
                 //  //               fontFamily: "roboto",
                 //  //               fontSize:
                 //  //               Get.width / AppFontsSize.appRegularTextSize,
                 //  //             ),
                 //  //           ),
                 //  //         ],
                 //  //       ),
                 //  //     ),
                 //  //   ),
                 //  // if (GetStorage().read("UserType") == "1")
                 //  //   Divider(
                 //  //     color: AppColors.grey,
                 //  //     thickness: 0.5,
                 //  //   ),
                 //  // if (GetStorage().read("UserType") == "2" ||
                 //  //     GetStorage().read("UserType") == "1")
                 //  //   GestureDetector(
                 //  //     onTap: () {
                 //  //       Navigator.pop(context);
                 //  //       Get.to(EmployeeTrackingList());
                 //  //     },
                 //  //     child: Container(
                 //  //       padding: EdgeInsets.all(Get.width / 45),
                 //  //       child: Row(
                 //  //         children: [
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Icon(
                 //  //             Icons.location_on,
                 //  //             color: AppColors.black,
                 //  //           ),
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Text(
                 //  //             'Employee Tracking',
                 //  //             style: TextStyle(
                 //  //               color: AppColors.black,
                 //  //               fontFamily: "roboto",
                 //  //               fontSize:
                 //  //               Get.width / AppFontsSize.appRegularTextSize,
                 //  //             ),
                 //  //           ),
                 //  //         ],
                 //  //       ),
                 //  //     ),
                 //  //   ),
                 //  // if (GetStorage().read("UserType") == "2" ||
                 //  //     GetStorage().read("UserType") == "1")
                 //  //   Divider(
                 //  //     color: AppColors.grey,
                 //  //     thickness: 0.5,
                 //  //   ),
                 //  // GestureDetector(
                 //  //   onTap: () {
                 //  //     Navigator.pop(context);
                 //  //     Get.to(PaymentScreen());
                 //  //   },
                 //  //   child: Container(
                 //  //     padding: EdgeInsets.all(Get.width / 45),
                 //  //     child: Row(
                 //  //       children: [
                 //  //         SizedBox(
                 //  //           width: Get.width / 28,
                 //  //         ),
                 //  //         Icon(
                 //  //           Icons.currency_rupee,
                 //  //           color: AppColors.black,
                 //  //         ),
                 //  //         SizedBox(
                 //  //           width: Get.width / 28,
                 //  //         ),
                 //  //         Text(
                 //  //           'Payments',
                 //  //           style: TextStyle(
                 //  //             color: AppColors.black,
                 //  //             fontFamily: "roboto",
                 //  //             fontSize:
                 //  //             Get.width / AppFontsSize.appRegularTextSize,
                 //  //           ),
                 //  //         ),
                 //  //       ],
                 //  //     ),
                 //  //   ),
                 //  // ),
                 //  // Divider(
                 //  //   color: AppColors.grey,
                 //  //   thickness: 0.5,
                 //  // ),
                 //  // if (GetStorage().read("UserType") == "2" ||
                 //  //     GetStorage().read("UserType") == "1")
                 //  //   GestureDetector(
                 //  //     onTap: () {
                 //  //       Navigator.pop(context);
                 //  //       Get.to(EmployeeBalanceList());
                 //  //     },
                 //  //     child: Container(
                 //  //       padding: EdgeInsets.all(Get.width / 45),
                 //  //       child: Row(
                 //  //         children: [
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Icon(
                 //  //             Icons.currency_rupee,
                 //  //             color: AppColors.black,
                 //  //           ),
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Text(
                 //  //             'Employee Balance',
                 //  //             style: TextStyle(
                 //  //               color: AppColors.black,
                 //  //               fontFamily: "roboto",
                 //  //               fontSize:
                 //  //               Get.width / AppFontsSize.appRegularTextSize,
                 //  //             ),
                 //  //           ),
                 //  //         ],
                 //  //       ),
                 //  //     ),
                 //  //   ),
                 //  // if (GetStorage().read("UserType") == "2" ||
                 //  //     GetStorage().read("UserType") == "1")
                 //  //   Divider(
                 //  //     color: AppColors.grey,
                 //  //     thickness: 0.5,
                 //  //   ),
                 //  // if (GetStorage().read("UserType") == "2" ||
                 //  //     GetStorage().read("UserType") == "1")
                 //  //   GestureDetector(
                 //  //     onTap: () {
                 //  //       Navigator.pop(context);
                 //  //       Get.to(EmployeeListScreen());
                 //  //     },
                 //  //     child: Container(
                 //  //       padding: EdgeInsets.all(Get.width / 45),
                 //  //       child: Row(
                 //  //         children: [
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Icon(
                 //  //             Icons.people,
                 //  //             color: AppColors.black,
                 //  //           ),
                 //  //           SizedBox(
                 //  //             width: Get.width / 28,
                 //  //           ),
                 //  //           Text(
                 //  //             'Employee List',
                 //  //             style: TextStyle(
                 //  //               color: AppColors.black,
                 //  //               fontFamily: "roboto",
                 //  //               fontSize:
                 //  //               Get.width / AppFontsSize.appRegularTextSize,
                 //  //             ),
                 //  //           ),
                 //  //         ],
                 //  //       ),
                 //  //     ),
                 //  //   ),
                 //  // if (GetStorage().read("UserType") == "2" ||
                 //  //     GetStorage().read("UserType") == "1")
                 //  //   Divider(
                 //  //     color: AppColors.grey,
                 //  //     thickness: 0.5,
                 //  //   ),
                 //  // GestureDetector(
                 //  //   onTap: () {
                 //  //     Navigator.pop(context);
                 //  //     Get.to(NotificationListScreen());
                 //  //   },
                 //  //   child: Container(
                 //  //     padding: EdgeInsets.all(Get.width / 45),
                 //  //     child: Row(
                 //  //       children: [
                 //  //         SizedBox(
                 //  //           width: Get.width / 28,
                 //  //         ),
                 //  //         Icon(
                 //  //           Icons.notification_add,
                 //  //           color: AppColors.black,
                 //  //         ),
                 //  //         SizedBox(
                 //  //           width: Get.width / 28,
                 //  //         ),
                 //  //         Text(
                 //  //           'Notifications',
                 //  //           style: TextStyle(
                 //  //             color: AppColors.black,
                 //  //             fontFamily: "roboto",
                 //  //             fontSize:
                 //  //             Get.width / AppFontsSize.appRegularTextSize,
                 //  //           ),
                 //  //         ),
                 //  //       ],
                 //  //     ),
                 //  //   ),
                 //  // ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
