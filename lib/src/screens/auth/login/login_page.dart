import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/widgets/toast.dart';
import 'package:beauty_connect_vendor/src/widgets/widgets.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    String? email;
    String? password;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),
            child:
                BaseViewModel<AuthViewModel>(builder: (context, model, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Log in',
                        textAlign: TextAlign.center,
                        style: GlobalStyles.h25.copyWith(
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(
                        height: 16.0,
                      ),
                      Row(
                        children: [
                          Text(
                            'Don’t have an account? ',
                            style: GlobalStyles.pSize16,
                          ),
                          const SizedBox(
                            width: 8.0,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                RouteNames.signupPage,
                              );
                            },
                            child: Text(
                              'Sign up',
                              style: GlobalStyles.pSize16.copyWith(
                                color: GlobalStyles.primaryColorOne,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  PrimaryFormField(
                    onChanged: (v) {
                      email = v;
                    },
                    hintText: 'Email Address',
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PrimaryFormField(
                    isObscure: model.isVisibleOne,
                    onChanged: (v) {
                      password = v;
                    },
                    hintText: 'Password',
                    suffixIcon: IconButton(
                      icon: Icon(
                        model.isVisibleOne
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        model.setVisibilityOne(!model.isVisibleOne);
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        RouteNames.forgotPassword,
                      );
                    },
                    child: Text(
                      'Forgot password?',
                      style: GlobalStyles.pSize14.copyWith(
                        color: const Color(0xFF4A4A4A),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 56,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 12.0,
                      bottom: 12,
                    ),
                    child: PrimaryButton(
                      isBusy: model.isBusy,
                      onPressed: () async {
                        if (email == null || !email!.contains('@')) {
                          return ToastUtil.showToast(
                            context,
                            'Please enter valid email',
                          );
                        } else if (password == null || password!.length < 6) {
                          return ToastUtil.showToast(
                            context,
                            'Password can not less than 6 characters',
                          );
                        }
                        final LoginRequestBody body = LoginRequestBody(
                          email: email!.trim().toLowerCase(),
                          password: password!.trim(),
                        );
                        ApiResponse res = await model.login(body);
                        if (res.isSuccess == true && context.mounted) {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            RouteNames.homePage,
                            (Route<dynamic> route) =>
                                false, // Removes all previous routes
                          );
                        } else {
                          ToastUtil.showToast(context, res.message.toString());
                        }
                      },
                      label: model.isBusy ? 'Please wait...' : 'Continue',
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
