import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/widgets/toast.dart';
import 'package:beauty_connect_vendor/src/widgets/widgets.dart';
import 'package:flutter/material.dart';

class SignupPageStepOne extends StatelessWidget {
  const SignupPageStepOne({super.key});

  @override
  Widget build(BuildContext context) {
    String? email;
    String? password;
    String? cPassword;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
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
                        'Sign Up',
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
                            'Already have an account?',
                            style: GlobalStyles.pSize16,
                          ),
                          const SizedBox(
                            width: 8.0,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, RouteNames.loginPage);
                            },
                            child: Text(
                              'Log in',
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
                    onChanged: (v) async{
                      email = v;
                      model.setEmail(v);
                      if (model.email!.contains('@')) {
                       ApiResponse res =   await model.emailExist(model.email);
                       if(res.isSuccess==true){
                        ToastUtil.showToast(context, 'Your email already attached to an account');
                       }
                      }
                    },
                    hintText: 'Email Address',
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PrimaryFormField(
                    onChanged: (v) {
                      password = v;
                    },
                    isObscure: model.isVisibleOne,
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
                    hintText: 'Create password',
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PrimaryFormField(
                    onChanged: (v) {
                      cPassword = v;
                    },
                    isObscure: model.isVisibleTwo,
                    suffixIcon: IconButton(
                      icon: Icon(
                        model.isVisibleTwo
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        model.setVisibilityTwo(!model.isVisibleTwo);
                      },
                    ),
                    hintText: 'Re-enter password',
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
                      onPressed: ()async {
                        if (email == null ||
                            email!.isEmpty ||
                            email!.contains('@') == false) {
                          return ToastUtil.showToast(
                            context,
                            'Please enter valid email',
                          );
                        } else if (password != cPassword ||
                            password!.length < 6) {
                          return ToastUtil.showToast(
                            context,
                            'Password must match and greater than 6',
                          );
                        }
                            ApiResponse res =   await model.emailExist(model.email);
                       if(res.isSuccess==true){
                        ToastUtil.showToast(context, 'Your email already attached to an account');
                       }else{
                        final SignupRequestBody body = SignupRequestBody(
                          email: email,
                          password: password,
                        );

                        Navigator.pushNamed(
                          context,
                          RouteNames.personalDetailsPage,
                          arguments: body,
                        );
                       }
                        
                      },
                      label:model.isBusy?'Please wait...': 'Continue',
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
