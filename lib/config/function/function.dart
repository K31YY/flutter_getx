import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_project_getx/config/theme/theme_style.dart';
import 'package:get/get.dart';

extension ListSpaceBetweenExtension on List<Widget> {
  List<Widget> withSpaceBetween({double? width, double? height}) => [
    for (int i = 0; i < length; i++) ...[
      if (i > 0) SizedBox(width: width, height: height),
      this[i],
    ],
  ];
}

void _showAlertDialog({
  required String iconAsset,
  required String title,
  required String message,
  required String buttonText,
  required void Function() onTap,
  double iconScale = 2,
}) {
  Get.dialog(
    barrierDismissible: false,
    LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;
        double screenHeight = constraints.maxHeight;
        bool isPortrait = screenHeight > screenWidth;

        double margin = screenWidth * 0.05;
        double padding = screenWidth * (isPortrait ? 0.05 : 0.02);
        double maxWidth = isPortrait ? screenWidth * 0.9 : screenWidth * 0.6;
        double maxHeight = isPortrait ? screenHeight * 0.4 : screenHeight * 0.5;

        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: maxWidth,
              maxHeight: maxHeight,
            ),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              margin: EdgeInsets.symmetric(horizontal: margin),
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.all(padding),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(iconAsset, scale: iconScale),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primarySwatch.shade900,
                      ),
                    ),
                    Text(
                      message,
                      style: TextStyle(
                        fontSize: 15,
                        color: AppTheme.primarySwatch.shade900,
                      ),
                    ),
                    const SizedBox(),
                    ElevatedButton(onPressed: onTap, child: Text(buttonText)),
                  ].withSpaceBetween(height: 10),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}

void processAlert({required String message, required void Function() onTap}) {
  _showAlertDialog(
    iconAsset: 'assets/icon/progress.gif',
    iconScale: 7,
    title: 'inProgress'.tr,
    message: message,
    buttonText: 'cancel',
    onTap: onTap,
  );
}

void sucessfullyAlert({
  required String message,
  required void Function() onTap,
}) {
  _showAlertDialog(
    iconAsset: 'assets/icon/verified.gif',
    title: 'confirm'.tr,
    message: message,
    buttonText: 'ok',
    onTap: onTap,
  );
}

void notificationAlert(String message) {
  Get.rawSnackbar(
    padding: const EdgeInsets.only(left: 28, top: 12, bottom: 10),
    messageText: Text(
      message,
      style: TextStyle(fontSize: 16, color: Colors.white),
    ),
    isDismissible: false,
    duration: const Duration(seconds: 3),
    backgroundColor: AppColors.redColor,
    icon: Container(
      alignment: Alignment.topRight,
      height: 18,
      width: 68,
      child: const Icon(
        Icons.error_outline_rounded,
        color: Colors.white,
        size: 18,
      ),
    ),
    margin: EdgeInsets.zero,
    snackStyle: SnackStyle.GROUNDED,
  );
}

class Functions {
  static void clipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.showSnackbar(
      GetSnackBar(
        message: 'Copied to clipboard',
        duration: Duration(seconds: 2),
      ),
    );
  }
}
