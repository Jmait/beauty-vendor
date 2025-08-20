import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/model/auth/profile.model.dart';
import 'package:beauty_connect_vendor/core/model/services/business_details.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/widgets/export_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SetupGuidePage extends StatelessWidget {
  const SetupGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16),
            child: BaseViewModel<AuthViewModel>(onModelReady: (model) {
             WidgetsBinding.instance.addPostFrameCallback((c)=>
              model.profile()
             );
            }, builder: (context, model, child) {
              final data = model.businessModel?.data?.business;

              if (model.isBusy) {
                return const Padding(
                  padding: EdgeInsets.only(top: 164.0),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 64.0, bottom: 40),
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        child: SvgPicture.asset(
                          'assets/icons/close.svg',
                          height: 40,
                          width: 40,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 40.0),
                    child: Text(
                      'Setup guide',
                      style: GlobalStyles.h25.copyWith(
                        fontSize: 25,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Container(
                    height: 105,
                    width: 391,
                    padding: const EdgeInsets.only(
                        top: 16, right: 24, left: 24, bottom: 16),
                    decoration: const BoxDecoration(
                        gradient: GlobalStyles.primaryLinearGradientColor),
                    child: Row(
                      children: [
                        SizedBox(
                          height: 48,
                          width: 223,
                          child: Text(
                            'Hi ${model.businessModel?.data?.firstName}, you’re almost done, just a few steps left',
                            style: GlobalStyles.pSize18
                                .copyWith(color: Colors.white),
                          ),
                        ),
                        const Expanded(
                          child: SizedBox(),
                        ),
                        Container(
                          height: 57,
                          width: 57,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            border: Border.all(
                              color: Colors.white,
                            ),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(50),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '${calculateCompletionPercentage(data: data)}%',
                              style: GlobalStyles.pSize16.copyWith(
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 56.28,
                  ),
                  SetupCard(
                    guideDetails: 'Add your business details',
                    isCompleted: data?.name != null,
                    onTap: () {
                      if (data?.name == null) {
                        Navigator.pushNamed(
                          context,
                          RouteNames.businessDetailsPage,
                        );
                      }
                    },
                  ),
                  SetupCard(
                    guideDetails: 'Add your business address',
                    isCompleted: data?.address != null,
                    onTap: () {
                      if (data?.address == null && data?.name != null) {
                        Navigator.pushNamed(
                          context,
                          RouteNames.businessAddressPage,
                          arguments: BusinessSetupRequestBody(
                            businessName: data?.name,
                            address: {
                              'place': data?.address,
                              'lat': data?.location?.coordinates![0],
                              'lng': data?.location?.coordinates![1]
                            },
                          ),
                        );
                      } else {
                        ToastUtil.showToast(
                          context,
                          'Please add your business details first',
                        );
                      }
                    },
                  ),
                  SetupCard(
                    guideDetails: 'Add a workplace photo',
                    isCompleted: data?.imagePath?.isNotEmpty == true,
                    onTap: () {
                      if (data?.imagePath?.isNotEmpty == false ||
                          data?.imagePath == null && data?.address != null) {
                        Navigator.pushNamed(
                          context,
                          RouteNames.uploadWorkPlaceImagePage,
                        );
                      } else {
                        ToastUtil.showToast(
                          context,
                          'Please add your business address first',
                        );
                      }
                    },
                  ),
                  SetupCard(
                    guideDetails: 'Set up your service category',
                    isCompleted: data?.serviceCategoryIds?.isNotEmpty == true,
                    onTap: () {
                      if (data?.serviceCategoryIds?.isNotEmpty == false &&
                          data?.imagePath?.isNotEmpty == true) {
                        Navigator.pushNamed(
                          context,
                          RouteNames.serviceCategory,
                          arguments: BusinessSetupRequestBody(
                            businessName: data?.name,
                            address: {
                              'place': data?.address,
                              'lat': data?.location?.coordinates![0],
                              'lng': data?.location?.coordinates![1]
                            },
                          ),
                        );
                      } else {
                        ToastUtil.showToast(
                          context,
                          'Please add your workplace photo first',
                        );
                      }
                    },
                  ),
                  SetupCard(
                    guideDetails: 'Set up your working hours',
                    isCompleted: data?.availability!.isNotEmpty == true,
                    onTap: () {
                      if (data?.availability!.isNotEmpty == false &&
                          data?.serviceCategoryIds!.isNotEmpty == true) {
                        Navigator.pushNamed(
                          context,
                          RouteNames.businessHoursPage,
                          arguments: BusinessSetupRequestBody(
                            businessName: data?.name,
                            address: {
                              'place': data?.address,
                              'lat': data?.location?.coordinates![0],
                              'lng': data?.location?.coordinates![1]
                            },
                          ),
                        );
                      } else {
                        ToastUtil.showToast(
                          context,
                          'Please add your service category first',
                        );
                      }
                    },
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

class SetupCard extends StatelessWidget {
  const SetupCard(
      {super.key,
      this.isCompleted = false,
      required this.guideDetails,
      this.onTap});
  final bool isCompleted;
  final String guideDetails;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: Container(
          height: 62,
          width: 396,
          padding:
              const EdgeInsets.only(top: 15, right: 24, left: 24, bottom: 15),
          child: Row(
            children: [
              isCompleted
                  ? Icon(
                      Icons.check_circle,
                      size: 32.0,
                    )
                  : Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: GlobalStyles.lightGreyColor,
                        ),
                        borderRadius: BorderRadius.all(
                          Radius.circular(50),
                        ),
                      ),
                    ),
              SizedBox(
                width: 8.0,
              ),
              Text(
                guideDetails,
                style: GlobalStyles.pSize16.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xFFABABAB)),
            borderRadius: BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
        ),
      ),
    );
  }
}



int calculateCompletionPercentage({
  BusinessDetailsModel? model,
  Business? data,
}) {
  int percent = 0;

    
  if (data != null) {
    print(data.name);
    if (data.name != null && data.name!.isNotEmpty) percent += 20;
    if (data.address != null && data.address!.isNotEmpty) percent += 20;
    if (data.serviceCategoryIds != null && data.serviceCategoryIds!.isNotEmpty)
      percent += 20;
    if (data.availability != null && data.availability!.isNotEmpty)
      percent += 20;
    if (data.imagePath != null && data.imagePath!.isNotEmpty) percent += 20;
  }
  print('$percent is percent');
  return percent;
}
