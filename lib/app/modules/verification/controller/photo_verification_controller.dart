import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:playymate/app/routes/app_pages.dart';

class PhotoVerificationController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  /// MAIN IMAGE
  final mainImage = Rxn<File>();

  /// EXTRA IMAGES
  final extraImage1 = Rxn<File>();
  final extraImage2 = Rxn<File>();

  // ============================
  // MAIN IMAGE PICK
  // ============================

  Future<void> pickMainImage() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (picked != null) {
      mainImage.value = File(picked.path);
    }
  }

  // ============================
  // EXTRA IMAGE PICK
  // ============================

  Future<void> pickExtraImage(int index) async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (picked == null) return;

    if (index == 1) {
      extraImage1.value = File(picked.path);
    } else {
      extraImage2.value = File(picked.path);
    }
  }

  // ============================
  // CONTINUE FLOW
  // ============================

  void continueFlow() {
    // if (mainImage.value == null) {
    //   Get.snackbar(
    //     "Photo Required",
    //     "Please upload a profile photo",
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return;
    // }

    /// go next screen
    Get.toNamed(Routes.VERIFICATION_STUDENT);
  }
}
