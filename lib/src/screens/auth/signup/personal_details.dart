import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:beauty_connect_vendor/src/widgets/forms.dart';
import 'package:beauty_connect_vendor/src/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PersonalDetailsPage extends StatelessWidget {
  const PersonalDetailsPage({super.key, required this.body});
  final SignupRequestBody body;
  @override
  Widget build(BuildContext context) {
    String? firstName;
    String? lastName;
    String? phoneNumber;
    TextEditingController emailController =
        TextEditingController(text: body.email);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          child: BaseViewModel<AuthViewModel>(builder: (context, model, child) {
            return Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 16,
                    ),
                    child: SizedBox(
                      height: 35,
                      // width: 244,
                      child: Text(
                        'Review and Confirm',
                        style: GlobalStyles.h1.copyWith(
                          fontSize: 25.92,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Stack(
                    children: [
                      Container(
                        height: 90,
                        width: 90,
                        child: Center(
                          child: Text(
                            'DO',
                            style: GlobalStyles.pSize20.copyWith(
                              fontSize: 36,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        decoration: BoxDecoration(
                          gradient: GlobalStyles.primaryLinearGradientColor,
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 57, left: 62),
                        child: SvgPicture.asset(
                          'assets/icons/image-pick.svg',
                          height: 32,
                          width: 32,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 48,
                  ),
                  PrimaryFormWithLabel(
                    label: 'First Name',
                    hintText: 'Danny',
                    onChanged: (v) {
                      firstName = v;
                    },
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  PrimaryFormWithLabel(
                    label: 'Last Name',
                    hintText: 'Danny',
                    onChanged: (v) {
                      lastName = v;
                    },
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  PrimaryFormWithLabel(
                    label: 'Email Address',
                    hintText: 'dannyyoung@gmail.com',
                    controller: emailController,
                    onChanged: (v) {},
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  PrimaryFormWithLabel(
                    label: 'Phone Number',
                    hintText: '+234',
                    onChanged: (v) {
                      phoneNumber = v;
                    },
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  const Divider(),
                  const SizedBox(
                    height: 8,
                  ),
                  PrimaryButton(
                    onPressed: () async {
                      if (firstName == null ||
                          firstName!.isEmpty ||
                          lastName == null ||
                          lastName!.isEmpty ||
                          phoneNumber == null ||
                          phoneNumber!.isEmpty ||
                          emailController.text.isEmpty) {
                        return ToastUtil.showToast(
                          context,
                          'Please fill all required fields',
                        );
                      }
                      final SignupRequestBody payload = SignupRequestBody(
                        firstName: firstName,
                        lastName: lastName,
                        email: emailController.text,
                        password: body.password,
                        phoneNumber: phoneNumber,
                        deviceId: 'xcdera',
                        type: 'BUSINESS',
                      );
                      ApiResponse res = await model.signup(payload);
                      if (res.isSuccess == true && context.mounted) {
                        Navigator.pushNamed(
                          context,
                          RouteNames.homePage,
                        );
                      } else {
                        return ToastUtil.showToast(
                          context,
                          res.message.toString(),
                        );
                      }
                    },
                    label: model.isBusy ? 'Please wait...' : 'Next step',
                  )
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

class PrimaryFormWithLabel extends StatelessWidget {
  const PrimaryFormWithLabel(
      {super.key,
      required this.label,
      required this.onChanged,
      this.readOnly = false,
      this.hintText,
      this.controller});
  final String label;
  final Function(String)? onChanged;
  final String? hintText;
  final bool readOnly;
  final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GlobalStyles.pSize16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        PrimaryFormField(
          onChanged: onChanged,
          controller: controller,
          readOnly: readOnly,
          hintText: hintText,
        ),
      ],
    );
  }
}
