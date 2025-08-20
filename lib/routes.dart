import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_vendor/src/screens/auth/forgot-password/change_password.dart';
import 'package:beauty_connect_vendor/src/screens/auth/forgot-password/password_page.dart';
import 'package:beauty_connect_vendor/src/screens/home/edit_profile.dart';
import 'package:flutter/material.dart';
import 'src/screens/screens.dart';

Route<RouteSettings> generateRoute(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case RouteNames.onboardingPage2:
      return MaterialPageRoute(
          builder: (_) => const SecondProductIntroductionPage());
    case RouteNames.onboardingPage3:
      return MaterialPageRoute(
          builder: (_) => const ThirdProductIntroductionPage());
    case RouteNames.signupStepOne:
      return MaterialPageRoute(builder: (_) => const SignupPageStepOne());
    case RouteNames.personalDetailsPage:
      final SignupRequestBody body =
          routeSettings.arguments as SignupRequestBody;
      return MaterialPageRoute(
        builder: (_) => PersonalDetailsPage(
          body: body,
        ),
      );
    case RouteNames.businessDetailsPage:
      return MaterialPageRoute(builder: (_) => const BusinessDetailsPage());
    case RouteNames.serviceCategory:
      final BusinessSetupRequestBody payload =
          routeSettings.arguments as BusinessSetupRequestBody;
      return MaterialPageRoute(
        builder: (_) => ServiceCategoryPage(
          incomingPayload: payload,
        ),
      );
    case RouteNames.businessAddressPage:
      final BusinessSetupRequestBody payload =
          routeSettings.arguments as BusinessSetupRequestBody;
      return MaterialPageRoute(
        builder: (_) => BusinessAddressPage(
          data: payload,
        ),
      );
    case RouteNames.businessHoursPage:
      final BusinessSetupRequestBody payload =
          routeSettings.arguments as BusinessSetupRequestBody;
      return MaterialPageRoute(
        builder: (_) => BusinessHoursPage(
          payload: payload,
        ),
      );
    case RouteNames.homePage:
      return MaterialPageRoute(builder: (_) => const PageNavigation());
    case RouteNames.setupGuidePage:
      return MaterialPageRoute(builder: (_) => const SetupGuidePage());
    case RouteNames.uploadWorkPlaceImagePage:
      return MaterialPageRoute(
          builder: (_) => const UploadWorkPlacePhotoPage());
    case RouteNames.addSocialPage:
      return MaterialPageRoute(builder: (_) => const AddSocialMediaPage());
    case RouteNames.createServicePage:
      return MaterialPageRoute(builder: (_) => const CreateServicePage());
    case RouteNames.serviceListPage:
      return MaterialPageRoute(builder: (_) => const ServiceListPage());
    case RouteNames.chatPage:
      final payload = routeSettings.arguments as ChatPageNavigationData;
      return MaterialPageRoute(
          builder: (_) => ChatPage(
                payload: payload,
              ));
    case RouteNames.myReviewsPage:
      return MaterialPageRoute(builder: (_) => const ReviewsPage());
    case RouteNames.loginPage:
      return MaterialPageRoute(builder: (_) => const LoginPage());
    case RouteNames.editProfilePage:
      final UserProfileDetails userProfileDetails =
          routeSettings.arguments as UserProfileDetails;
      return MaterialPageRoute(
        builder: (_) => EditProfilePage(
          userProfileDetails: userProfileDetails,
        ),
      );
    case RouteNames.resetPassword:
      final CodeRequestVerification payload =
          routeSettings.arguments as CodeRequestVerification;
      return MaterialPageRoute(
        builder: (_) => ResetPasswordPage(
          payload: payload,
        ),
      );
    case RouteNames.forgotPassword:
      return MaterialPageRoute(builder: (_) => const ForgotPasswordPage());
    case RouteNames.changePassword:
      return MaterialPageRoute(builder: (_) => const ChangePasswordPage());
    case RouteNames.signupPage:
      return MaterialPageRoute(builder: (_) => const SignupPageStepOne());
    case RouteNames.feedbackSupportPage:
      return MaterialPageRoute(builder: (_) => const FeedbackSupportPage());
    case RouteNames.settingsPage:
      return MaterialPageRoute(builder: (_) => const SettingsPage());
    case RouteNames.codeVerification:
          final CodeRequestVerification payload =
          routeSettings.arguments as CodeRequestVerification;
      return MaterialPageRoute(builder: (_) =>  CodeverificationPage(payload: payload,),);
    default:
      return MaterialPageRoute(
          builder: (_) => const SecondProductIntroductionPage());
  }
}
