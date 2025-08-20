import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/screens/auth/auth.dart';
import 'package:beauty_connect_vendor/src/screens/notifications/activity/appointment.dart';
import 'package:beauty_connect_vendor/src/widgets/export_widgets.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key, required this.userProfileDetails});
  final UserProfileDetails userProfileDetails;
  @override
  Widget build(BuildContext context) {
    final TextEditingController phoneNumberController =
        TextEditingController(text: userProfileDetails.phoneNumber.toString());
    final TextEditingController firstNameController =
        TextEditingController(text: userProfileDetails.firstName.toString());
    final TextEditingController lastNameController =
        TextEditingController(text: userProfileDetails.lastName.toString());
    final TextEditingController emailController =
        TextEditingController(text: userProfileDetails.email.toString());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
        ),
        child: BaseViewModel<AuthViewModel>(builder: (context, model, child) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Edit Profile',
                  style: GlobalStyles.pSize20.copyWith(
                    fontSize: 24.0,
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                InkWell(
                  onTap: () async {
                    final ImagePicker picker = ImagePicker();
                    final XFile? file =
                        await picker.pickImage(source: ImageSource.gallery);
                    if (file != null) {
                      model.uploadImageFile(file);
                    }
                  },
                  child: model.isBusy
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : LoggedInUserImagePlaceholder(
                          imageUrl: model.profileImage ?? globalImageUrl,
                        ),
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryFormWithLabel(
                  label: 'First name',
                  controller: firstNameController,
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryFormWithLabel(
                  label: 'Last name',
                  controller: lastNameController,
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryFormWithLabel(
                  label: 'Email address',
                  readOnly: true,
                  controller: emailController,
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryFormWithLabel(
                  label: 'Phone number',
                  controller: phoneNumberController,
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryButton(
                  onPressed: () async {
                    if (emailController.text.contains('@') == false) {
                      return ToastUtil.showToast(
                        context,
                        'Enter valid email address',
                      );
                    }
                    EditProfileBody body = EditProfileBody(
                      firstName: firstNameController.text.trim(),
                      lastName: lastNameController.text.trim(),
                      image: model.profileImage ?? globalImageUrl,
                      phoneNumber: phoneNumberController.text.trim(),
                      notificationId: null,
                      email: emailController.text.trim(),
                    );
                    ApiResponse response = await model.editProfile(body);
                    if (context.mounted && response.isSuccess == true) {
                      ToastUtil.showToast(
                        context,
                        response.message.toString(),
                        isError: false,
                      );
                      Navigator.pop(context);
                      return;
                    } else {
                      ToastUtil.showToast(
                        context,
                        response.message.toString(),
                        isError: false,
                      );
                      Navigator.pop(context);
                    }
                  },
                  label: model.isBusy ? 'Please wait...' : 'Save',
                )
              ],
            ),
          );
        }),
      ),
    );
  }
}

class UserProfileDetails {
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  UserProfileDetails({
    this.email,
    this.firstName,
    this.lastName,
    this.phoneNumber,
  });
}
