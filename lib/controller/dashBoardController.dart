
import 'package:get/get.dart';
import 'package:mcpl/apiCall/api_Calling.dart';
import 'package:mcpl/common/appcolor_Screen.dart';
import 'package:mcpl/model/dashBoard_Model.dart';


class DashBoardController extends GetxController {
  RxList<DashBoardModel> dashboardModel = <DashBoardModel>[].obs;
  late Future<DashBoardModel> dashboardObs;
  var isLoading = false.obs;
  var isUserLoggedIn = false.obs;

  void dashboardCall() {
    isLoading(true);
    dashboardModel.clear();
  dashboardObs = ApiCalling().dashboardResponse();
    dashboardObs.then((value) {

      dashboardModel.add(value);
      isLoading(false);
      update();
      if (value.status.toString() == "200") {
      } else if (value.status.toString() == "201") {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: AppColors.blue);
      }
    });
  }
}
