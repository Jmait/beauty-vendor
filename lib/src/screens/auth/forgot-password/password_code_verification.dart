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

class CodeverificationPage extends StatefulWidget {
  const CodeverificationPage({
    super.key,
   required this.payload,
  });

  final CodeRequestVerification? payload;

  @override
  State<CodeverificationPage> createState() => _CodeverificationPageState();
}

class _CodeverificationPageState extends State<CodeverificationPage> {
  final List<FocusNode> _focusNodes = List.generate(5, (index) => FocusNode());
  final List<TextEditingController> _controllers =
      List.generate(5, (index) => TextEditingController());
  @override
  void initState() {
    super.initState();
    for (var i = 0; i < _controllers.length; i++) {
      _controllers[i].addListener(() {
        if (_controllers[i].text.length == 1) {
          if (i < _controllers.length - 1) {
            _focusNodes[i + 1].requestFocus();
          }
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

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
                      'Enter Code',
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
                  Center(
                    child: Text(
                      'Please enter the verification code sent ${widget.payload?.email}',
                      style: GlobalStyles.pSize16,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  Row(
                      children: List.generate(
                    5,
                    (index) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CodeVerificationForm(
                          focusNode: _focusNodes[index],
                          controller: _controllers[index],
                          onChanged: (v) {
                            print(v);
                            if (v.length == 1 &&
                                index < _focusNodes.length - 1) {
                              _focusNodes[index + 1].requestFocus();
                            } else if (v.isEmpty && index > 0) {
                              _focusNodes[index - 1].requestFocus();
                            }
                          },
                        ),
                      ),
                    ),
                  )),
                  const SizedBox(
                    height: 40,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 70,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Didn’t get an email?',
                          style: GlobalStyles.pSize16,
                        ),
                        const SizedBox(
                          width: 8.0,
                        ),
                        GestureDetector(
                          onTap: () async {
                            ApiResponse response = await model
                                .resetToken(widget.payload?.codeToken);
                            if (response.isSuccess == true && context.mounted) {
                              ToastUtil.showToast(
                                context,
                                response.message.toString(),
                                isError: false,
                              );
                            }
                          },
                          child: Text(
                            'Resend',
                            style: GlobalStyles.pSize16.copyWith(
                              color: GlobalStyles.primaryColorOne,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 118,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 16.0,
                      right: 16.0,
                      bottom: 16.0,
                    ),
                    child: PrimaryButton(
                      onPressed: () async {
                        ApiResponse response = await model.verifyPassResetOtp(
                          codeToken: widget.payload?.codeToken,
                          code: _controllers
                              .map((controller) => controller.text.trim())
                              .join().trim(),
                        );
                        if (response.isSuccess == true && context.mounted) {
                          Navigator.pushNamed(
                            context,
                            RouteNames.resetPassword,
                            arguments: CodeRequestVerification(
                              code: _controllers
                                  .map((controller) => controller.text)
                                  .join().trim(),
                              codeToken: widget.payload?.codeToken,
                            ),
                          );
                        } else {
                          ToastUtil.showToast(
                            context,
                            response.message.toString(),
                          );
                        }
                      },
                      label: model.isBusy ? 'Please wait...' : 'Verify',
                    ),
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
