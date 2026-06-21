import 'package:flutter/foundation.dart';
import 'package:flutter_project_getx/core/data/data.dart';
import 'package:flutter_project_getx/modules/shop/notification/notification_data_model.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  NotificationDataModel notificationDataModel = NotificationDataModel();

  var loading = true.obs;

  Future<NotificationDataModel> loadingData() async {
    loading.value = true;
    try {
      await Future.delayed(Duration(seconds: 1));
      notificationDataModel = NotificationDataModel.fromJson(
        Datas.notificationData,
      );
      return notificationDataModel;
    } catch (e) {
      debugPrint('Failed to load notification data: $e');
      rethrow;
    } finally {
      loading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadingData();
  }
}
