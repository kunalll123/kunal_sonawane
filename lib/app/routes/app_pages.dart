import 'package:get/get.dart';
import 'package:playymate/app/modules/login/bindings/login_code_binding.dart';
import 'package:playymate/app/modules/login/bindings/login_email_binding.dart';
import 'package:playymate/app/modules/login/bindings/login_name_binding.dart';
import 'package:playymate/app/modules/login/bindings/login_otp_binding.dart';
import 'package:playymate/app/modules/login/bindings/login_phone_binding.dart';
import 'package:playymate/app/modules/login/bindings/login_start_binding.dart';
import 'package:playymate/app/modules/login/screens/login1.dart';
import 'package:playymate/app/modules/login/screens/login2.dart';
import 'package:playymate/app/modules/login/screens/login3.dart';
import 'package:playymate/app/modules/login/screens/login4.dart';
import 'package:playymate/app/modules/login/screens/login5.dart';
import 'package:playymate/app/modules/login/screens/login6.dart';
import 'package:playymate/app/modules/onboarding/bindings/language_binding.dart';
import 'package:playymate/app/modules/onboarding/bindings/onboarding3_binding.dart';
import 'package:playymate/app/modules/onboarding/bindings/onboarding4_binding.dart';
import 'package:playymate/app/modules/onboarding/bindings/onboarding_binding.dart';
import 'package:playymate/app/modules/onboarding/screens/language_selection_screen.dart';
import 'package:playymate/app/modules/onboarding/screens/onboarding1_screen.dart';
import 'package:playymate/app/modules/onboarding/screens/onboarding3_screen.dart';
import 'package:playymate/app/modules/onboarding/screens/onboarding4_screen.dart';
import 'package:playymate/app/modules/onboarding/screens/onboarding8_screen.dart';
import 'package:playymate/app/modules/sports/bindings/sports_binding.dart';
import 'package:playymate/app/modules/sports/screens/sports_screen.dart';
import 'package:playymate/app/modules/verification/bindings/age_verification_binding.dart';
import 'package:playymate/app/modules/verification/bindings/face_verification_binding.dart';
import 'package:playymate/app/modules/verification/bindings/gender_verification_binding.dart';
import 'package:playymate/app/modules/verification/bindings/location_binding.dart';
import 'package:playymate/app/modules/verification/bindings/location_verification_binding.dart';
import 'package:playymate/app/modules/verification/bindings/parent_consent_binding.dart';
import 'package:playymate/app/modules/verification/bindings/photo_verification_binding.dart';
import 'package:playymate/app/modules/verification/bindings/professional_profile_binding.dart';
import 'package:playymate/app/modules/verification/bindings/profile_setup_binding.dart';
import 'package:playymate/app/modules/verification/bindings/verification10_binding.dart';
import 'package:playymate/app/modules/verification/bindings/verification11_binding.dart';
import 'package:playymate/app/modules/verification/bindings/verification7_binding.dart';
import 'package:playymate/app/modules/verification/bindings/verification9_binding.dart';
import 'package:playymate/app/modules/verification/screens/PersonalVerification9Screen.dart';
import 'package:playymate/app/modules/verification/screens/verification1.dart';
import 'package:playymate/app/modules/verification/screens/verification10_screen.dart';
import 'package:playymate/app/modules/verification/screens/verification11_screen.dart';
import 'package:playymate/app/modules/verification/screens/verification12_screen.dart';
import 'package:playymate/app/modules/verification/screens/verification2.dart';
import 'package:playymate/app/modules/verification/screens/verification3.dart';
import 'package:playymate/app/modules/verification/screens/verification4.dart';
import 'package:playymate/app/modules/verification/screens/verification5.dart';
import 'package:playymate/app/modules/verification/screens/verification6.dart';
import 'package:playymate/app/modules/verification/screens/verification7_screen.dart';
import 'package:playymate/app/modules/verification/screens/verification8_screen.dart';
import 'package:playymate/app/modules/verification/screens/verification9_screen.dart';
import 'package:playymate/app/modules/verification/screens/verification_success_screen.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  // static const INITIAL = Routes.HOME;
  // static const INITIAL = Routes.ONBOARDING1;
  static const INITIAL = Routes.LANGUAGE;
  static final routes = [
    // GetPage(
    //   name: _Paths.HOME,
    //   page: () => const HomeView(),
    //   binding: HomeBinding(),
    // ),
    // GetPage(
    //   name: Routes.SPORTS,
    //   page: () => SportsScreen(),
    //   binding: SportsBinding(),
    // ),
    GetPage(
      name: Routes.ONBOARDING1,
      page: () => const Onboarding1Screen(),
      binding: OnboardingBinding(),
    ),

    GetPage(
      name: Routes.LANGUAGE,
      page: () => const LanguageSelectionScreen(),
      binding: LanguageBinding(),
    ),

    GetPage(
      name: Routes.ONBOARDING3,
      page: () => const Onboarding3Screen(),
      binding: Onboarding3Binding(),
    ),

    GetPage(
      name: Routes.ONBOARDING4,
      page: () => const Onboarding4Screen(),
      binding: Onboarding4Binding(),
    ),
    GetPage(name: Routes.ONBOARDING8, page: () => const Onboarding8Screen()),

    GetPage(
      name: Routes.LOGIN_START,
      page: () => const LoginStartScreen(),
      binding: LoginStartBinding(),
    ),
    GetPage(
      name: Routes.LOGIN_PHONE,
      page: () => const LoginPhoneScreen(),
      binding: LoginPhoneBinding(),
    ),

    GetPage(
      name: Routes.LOGIN_OTP,
      page: () => const LoginOtpScreen(),
      binding: LoginOtpBinding(),
    ),

    GetPage(
      name: Routes.LOGIN_EMAIL,
      page: () => const LoginEmailScreen(),
      binding: LoginEmailBinding(),
    ),

    GetPage(
      name: Routes.LOGIN_CODE,
      page: () => const LoginCodeScreen(),
      binding: LoginCodeBinding(),
    ),

    GetPage(
      name: Routes.LOGIN_NAME,
      page: () => const LoginNameScreen(),
      binding: LoginNameBinding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_GENDER,
      page: () => const GenderVerificationScreen(),
      binding: GenderVerificationBinding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_AGE,
      page: () => const AgeVerificationScreen(),
      binding: AgeVerificationBinding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_PERSONAL2,
      page: () => const PersonalVerification2Screen(),
      binding: ParentConsentBinding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_PERSONAL4,
      page: () => const PersonalVerification4Screen(),
      binding: LocationVerificationBinding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_PERSONAL5,
      page: () => PersonalVerification5Screen(),
      binding: LocationBinding(),
    ),

    GetPage(
      name: '/verification6',
      page: () => const PersonalVerification6Screen(),
      binding: PhotoVerificationBinding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_PHOTO,
      page: () => const PersonalVerification6Screen(),
      binding: PhotoVerificationBinding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_STUDENT,
      page: () => const PersonalVerification7Screen(),
      binding: Verification7Binding(),
    ),
    GetPage(
      name: Routes.VERIFICATION_STUDENT,
      page: () => const PersonalVerification7Screen(),
      binding: Verification7Binding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_PROFILE,
      page: () => const PersonalVerification8Screen(),
      binding: ProfileSetupBinding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_PROFESSIONAL,
      page: () => const PersonalVerification15Screen(),
      binding: ProfessionalProfileBinding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_9,
      page: () => const PersonalVerification9Screen(),
      binding: Verification9Binding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_AADHAR,
      page: () => const PersonalVerification10Screen(),
      binding: Verification10Binding(),
    ),

    GetPage(
      name: Routes.VERIFICATION_OTP,
      page: () => const PersonalVerification11Screen(),
      binding: Verification11Binding(),
    ),
    GetPage(
      name: Routes.VERIFICATION_11,
      page: () => const PersonalVerification11Screen(),
      binding: Verification11Binding(),
    ),
    GetPage(
      name: Routes.FACE_VERIFICATION,
      page: () => const FaceVerificationScreen(),
      binding: FaceVerificationBinding(),
    ),
    GetPage(
      name: Routes.VERIFICATION_SUCCESS,
      page: () => const VerificationSuccessScreen(),
    ),
  ];
}
