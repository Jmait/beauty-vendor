import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/widgets/toast.dart';
import 'package:beauty_connect_vendor/src/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({
    super.key,
    this.payload,
  });
  final CodeRequestVerification? payload;

  @override
  Widget build(BuildContext context) {
    String? password;
    String? cPassword;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0),
          child: SingleChildScrollView(
            child:
                BaseViewModel<AuthViewModel>(builder: (context, model, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Reset password',
                      style: GlobalStyles.h25.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 88,
                  ),
                  Center(child: SvgPicture.asset(SvgIcons.padLockBig)),
                  const SizedBox(
                    height: 32,
                  ),
                  SizedBox(
                    width: 350,
                    height: 48,
                    child: Text(
                      'Enter the new password you want to set',
                      textAlign: TextAlign.center,
                      style: GlobalStyles.pSize16,
                    ),
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  PrimaryFormField(
                      suffixIcon: IconButton(
                      icon: Icon(
                        model.isVisibleOne
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        model.setVisibilityOne(!model.isVisibleOne);
                      },),
                    isObscure: model.isVisibleOne,
                    onChanged: (v) {
                      password = v;
                    },
                    
                    hintText: 'Enter password',
                  ),
                  const SizedBox(
                    height: 19,
                  ),
                  PrimaryFormField(
                    isObscure: model.isVisibleTwo,
                      suffixIcon: IconButton(
                      icon: Icon(
                        model.isVisibleTwo
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        model.setVisibilityTwo(!model.isVisibleTwo);
                      },),
                    onChanged: (v) {
                      cPassword = v;
                    },
                    hintText: 'Re-enter password',
                  ),
                  const SizedBox(
                    height: 56,
                  ),
                  PrimaryButton(
                    onPressed:model.isBusy?null: () async {
                      if (password != cPassword) {
                        ToastUtil.showToast(
                          context,
                          'Password does not match',
                        );
                        return;
                      }
                      ApiResponse response = await model.resetPassword(
                        payload?.code,
                        payload?.codeToken,
                        password,
                      );
                      if (response.isSuccess == true) {
                        Navigator.popAndPushNamed(
                          context,
                          RouteNames.loginPage,
                        );
                      } else {
                        ToastUtil.showToast(
                          context,
                          response.message.toString(),
                        );
                      }
                    },
                    label: model.isBusy ? 'Please wait...' : 'Submit',
                  )
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
