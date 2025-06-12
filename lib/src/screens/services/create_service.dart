import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_vendor/src/screens/auth/signup/personal_details.dart';

import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:beauty_connect_vendor/src/widgets/export_widgets.dart';

import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';

class CreateServicePage extends StatelessWidget {
  const CreateServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<DurationOfServiceModel> duration = [
      DurationOfServiceModel(name: '30 mins', value: '30'),
      DurationOfServiceModel(name: '1 hour', value: '60'),
      DurationOfServiceModel(name: '2 hours', value: '180'),
    ];
    String? serviceName;
    String? price;
    String? priceType;
    String? durationValue = '30';
    String? categoryId;
    print('calling');
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: const EdgeInsets.only(
            left: 17.0,
            right: 17.0,
          ),
          child: BaseViewModel<ServiceApiVm>(onModelReady: (model) {
            print('called');
            WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
              model.getMyBusinessCategory('$globalBusinessId');
            });
          }, builder: (context, model, child) {
            return Stack(
              alignment: AlignmentDirectional.bottomCenter,
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 60),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding:
                                const EdgeInsets.only(top: 64.0, bottom: 40),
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
                            'Create Service',
                            style: GlobalStyles.h25.copyWith(
                              fontSize: 25,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        PrimaryDropdownField(
                            onChanged: (v) {
                              categoryId = v;
                            },
                            value: model.serviceCategory!.isEmpty
                                ? null
                                : model.serviceCategory!.first.id,
                            fieldLabel: 'Category',
                            hint: model.isBusy == true
                                ? 'Please wait...'
                                : 'Select Category',
                            items: model.serviceCategory!
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e.id,
                                    child: Text('${e.service}'),
                                  ),
                                )
                                .toList()),
                        const SizedBox(
                          height: 20,
                        ),
                        PrimaryFormWithLabel(
                          label: 'Service name',
                          onChanged: (v) {
                            serviceName = v;
                          },
                        ),
                        const SizedBox(
                          height: 24,
                        ),
                        const PrimaryDropdownField(
                          fieldLabel: 'Service available for',
                          items: [],
                          hint: 'Everyone',
                        ),
                        const SizedBox(
                          height: 64,
                        ),
                        Text(
                          'Pricing and Duration',
                          style: GlobalStyles.pSize20.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(
                          width: 350,
                          height: 86,
                          child: Text(
                            'Add the pricing options and duration of the service',
                            style: GlobalStyles.pSize16,
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: PrimaryDropdownField(
                                value: duration.first.value,
                                onChanged: (v) {
                                  durationValue = v;
                                },
                                fieldLabel: 'Duration',
                                width: 189,
                                items: duration
                                    .map((e) => DropdownMenuItem(
                                          value: e.value,
                                          child: Text('${e.name}',
                                              style: GlobalStyles.pSize16),
                                        ))
                                    .toList(),
                                height: 85,
                              ),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Expanded(
                              child: PrimaryDropdownField(
                                value: 'Fixed',
                                onChanged: (v) {
                                  priceType = v;
                                },
                                fieldLabel: 'Price type',
                                width: 189,
                                items: [
                                  DropdownMenuItem(
                                    value: 'Fixed',
                                    child: Text('Fixed',
                                        style: GlobalStyles.pSize16),
                                  ),
                                  DropdownMenuItem(
                                    value: 'General',
                                    child: Text(
                                      'General',
                                      style: GlobalStyles.pSize16,
                                    ),
                                  ),
                                ],
                                height: 85,
                              ),
                            ),
                          ],
                        ),
                        PrimaryFormWithLabel(
                          label: 'Price',
                          hintText: 'NGN 0.0',
                          onChanged: (v) {
                            price = v;
                            print('price: $price');
                          },
                        ),
                      ]),
                ),
                PrimaryButton(
                    onPressed: () async {
                      ServiceCreationRequestBody body =
                          ServiceCreationRequestBody(
                              name: serviceName,
                              price: int.parse('$price'),
                              serviceCategoryId: categoryId,
                              duration: int.parse('$durationValue'),
                              depositPercentage: 100,
                              priceType: 'FIXED',
                              serviceAvailability: 'EVERYONE',
                              numberOfSpecialist: 0);
                      ApiResponse res = await model.createService(body);
                      if (res.isSuccess == true && context.mounted) {
                        ToastUtil.showToast(
                          context,
                          'Service successfully created',
                          isError: false,
                        );
                        Navigator.pop(context);
                      } else {
                        return ToastUtil.showToast(
                          context,
                          res.message.toString(),
                        );
                      }
                    },
                    label: 'Save')
              ],
            );
          }),
        ),
      ),
    );
  }
}

class ServiceCreationRequestBody {
  String? serviceCategoryId;
  String? name;
  String? serviceAvailability;
  int? duration;
  String? priceType;
  int? price;
  int? numberOfSpecialist;
  int? depositPercentage;
  ServiceCreationRequestBody(
      {this.depositPercentage,
      this.duration,
      this.name,
      this.numberOfSpecialist,
      this.price,
      this.priceType,
      this.serviceAvailability,
      this.serviceCategoryId});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['name'] = name;
    data['price'] = price;
    data['duration'] = duration;
    data['serviceAvailability'] = serviceAvailability;
    data['depositPercentage'] = depositPercentage;
    data['numberOfSpecialist'] = numberOfSpecialist;
    data['serviceCategoryId'] = serviceCategoryId;
    data['priceType'] = priceType;
    return data;
  }
}

class DurationOfServiceModel {
  String? value;
  String? name;
  DurationOfServiceModel({this.value, this.name});
}

class PrimaryDropdownField extends StatelessWidget {
  const PrimaryDropdownField(
      {super.key,
      this.width = 394,
      this.height = 60,
      this.hint = '',
      this.onChanged,
      this.value,
      required this.items,
      this.fieldLabel = ''});
  final double width;
  final double height;
  final String hint;
  final String fieldLabel;
  final Function(dynamic v)? onChanged;
  final List<DropdownMenuItem<dynamic>> items;
  final String? value;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          fieldLabel,
          style: GlobalStyles.pSize16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        SizedBox(
          width: width,
          height: height,
          child: DropdownButtonFormField<dynamic>(
              value: value,
              hint: Text(
                hint,
                style: GlobalStyles.pSize16,
              ),
              icon: SvgPicture.asset(
                'assets/icons/arrow-down.svg',
                height: 40,
                width: 40,
              ),
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(40),
                  ),
                  borderSide: BorderSide(
                    color: Color(0xFF4A4A4A),
                  ),
                ),
              ),
              items: items,
              onChanged: onChanged),
        ),
      ],
    );
  }
}
