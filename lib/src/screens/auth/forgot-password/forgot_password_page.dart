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

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),
            child:
                BaseViewModel<AuthViewModel>(builder: (context, model, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Forgot password',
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
                      'Enter the email linked to this account to receive a reset link',
                      style: GlobalStyles.pSize14,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    height: 64,
                  ),
                  PrimaryFormField(
                    onChanged: (v) {
                       model.setEmail(v);
                    },
                    hintText: 'Email address',
                  ),
                  const SizedBox(
                    height: 56,
                  ),
                  PrimaryButton(
                    onPressed: () async {
                      if (model.email == null || !model.email!.contains('@')) {
                        ToastUtil.showToast(
                          context,
                          'Please enter valid email',
                        );
                      } else {
                        ApiResponse response =
                            await model.getResetPasswordCode(model.email?.trim().toLowerCase());
                        if (response.isSuccess == true && context.mounted) {
                          Navigator.pushNamed(
                            context,
                            RouteNames.codeVerification,
                            arguments: CodeRequestVerification(
                              codeToken: model.resetCodeToken,
                              email: model.email,
                            ),
                          );
                        } else {
                          ToastUtil.showToast(
                            context,
                            response.message.toString(),
                          );
                        }
                      }
                    },
                    label: model.isBusy ? 'Please wait...' : 'Send',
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
