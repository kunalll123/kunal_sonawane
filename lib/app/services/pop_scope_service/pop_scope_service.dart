import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PopScopeService extends GetxService {
  Future<PopScopeService> init() async {
    return this;
  }

  /// Handle back button press with confirmation dialog
  Future<bool> onWillPop(
    BuildContext context, {
    String? title,
    String? message,
    String? confirmText,
    String? cancelText,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title ?? 'confirm_exit'.tr),
        content: Text(message ?? 'exit_app_message'.tr),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelText ?? 'cancel'.tr),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmText ?? 'exit'.tr),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// Handle back button press without confirmation
  bool onWillPopSimple() {
    return true;
  }

  /// Handle back button press with custom logic
  Future<bool> onWillPopCustom({
    required Future<bool> Function() customLogic,
  }) async {
    return await customLogic();
  }
}
