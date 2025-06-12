import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/widgets/toast.dart';
import 'package:beauty_connect_vendor/src/widgets/widgets.dart';
import 'package:flutter/material.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    String? oldPassword;
    String? newPassword;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.only(
            left: 16.0,
            right: 16.0,
          ),
          child: SingleChildScrollView(
            child:
                BaseViewModel<AuthViewModel>(builder: (context, model, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Change password',
                      style: GlobalStyles.h16.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 48,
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
                    onChanged: (v) {
                      oldPassword = v;
                    },
                    hintText: 'Enter old password',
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
                      },
                    ),
                    onChanged: (v) {
                      newPassword = v;
                    },
                    hintText: 'Enter new password',
                  ),
                  const SizedBox(
                    height: 56,
                  ),
                  PrimaryButton(
                    onPressed: () async {
                      if (oldPassword!.length < 6 || newPassword!.length < 6) {
                        ToastUtil.showToast(
                          context,
                          'Password can not less than 6 characters',
                        );
                        return;
                      }
                      ChangePasswordBody body = ChangePasswordBody(
                        newPassword,
                        oldPassword,
                      );

                      ApiResponse response = await model.changePassword(body);
                      if (response.isSuccess == true && context.mounted) {
                        ToastUtil.showToast(
                          context,
                          response.message.toString(),
                          isError: false,
                        );
                        Navigator.pop(context);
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
