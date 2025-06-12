import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/services_vm/service_api_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ServiceListPage extends StatelessWidget {
  const ServiceListPage({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.pushNamed(context, RouteNames.createServicePage);
            // Define the action on button press
          },
          label: Row(
            children: [
              Text(
                'Add',
                style: GlobalStyles.pSize16,
              ),
              const SizedBox(width: 4),
              Icon(Icons.add),
            ],
          ),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Colors.black),
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        appBar: AppBar(
          backgroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 17.0, right: 17.0),
          child: BaseViewModel<ServiceApiVm>(onModelReady: (model) {
            WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
              model.getMyService('$globalBusinessId');
            });
          }, builder: (context, model, child) {
            if (model.isBusy) return Center(child: CircularProgressIndicator());
            if (model.services!.isEmpty)
              return Padding(
                padding: const EdgeInsets.only(top: 78.0),
                child: Center(
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        SvgIcons.noServiceCreaated,
                      ),
                      SizedBox(
                        height: 24,
                      ),
                      Text(
                        'No Services set up',
                        style: GlobalStyles.pSize16.copyWith(
                          fontSize: 21,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(
                        height: 16.0,
                      ),
                      Text(
                        'You do not have any services set up yet, create your service listing here',
                        textAlign: TextAlign.center,
                        style: GlobalStyles.pSize16,
                      ),
                    ],
                  ),
                ),
              );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Services',
                  style: GlobalStyles.h25.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                Column(
                  children: List.generate(
                    model.services!.length,
                    (index) => Container(
                      height: 148,
                      padding: EdgeInsets.all(16),
                      width: 395,
                      decoration: BoxDecoration(
                        color: Color(0xFFFFF5FA),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${model.services![index].name}',
                            style: GlobalStyles.pSize20.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Expanded(child: SizedBox()),
                          Row(
                            children: [
                              Text(
                                '${model.services![index].priceType}',
                                style: GlobalStyles.pSize16,
                              ),
                              const Expanded(child: SizedBox()),
                              Text(
                                'N${model.services![index].price}',
                                style: GlobalStyles.pSize16,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
