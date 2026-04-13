import 'package:get/get.dart';
import 'package:mcpl/apiCall/api_Calling.dart';
import 'package:mcpl/common/appcolor_Screen.dart';
import 'package:mcpl/controller/dashBoardController.dart';
import 'package:mcpl/model/attendance_Model.dart';

class AttendanceController extends GetxController {
  RxList<AttendanceModel> attendanceModel = <AttendanceModel>[].obs;

  DashBoardController _dashBoardController = Get.put(DashBoardController());

  late Future<AttendanceModel> attendanceObs;
  var isLoading = false.obs;
  var isUserLoggedIn = false.obs;


  void attendanceCall() {
    isLoading(true);
    attendanceObs = ApiCalling().attendanceResponse();
    attendanceObs.then((value) {
      attendanceModel.clear();
      attendanceModel.add(value);
      isLoading(false);
      update();
      if (value.status.toString() == "200") {
        _dashBoardController.dashboardCall();
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: AppColors.blue);
      }
    });
  }
}
