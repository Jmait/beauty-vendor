import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ServiceListPage extends StatelessWidget {
  const ServiceListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BaseViewModel<ServiceApiVm>(
        onModelReady: (model) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            model.getMyService('$globalBusinessId');
          });
        },
        builder: (context, model, child) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              scrolledUnderElevation: 0,
              elevation: 0,
            ),
            floatingActionButton: (model.services != null && model.services!.isNotEmpty)
                ? FloatingActionButton.extended(
                    elevation: 0,
                    onPressed: () {
                      Navigator.pushNamed(context, RouteNames.createServicePage);
                    },
                    label: Row(
                      children: [
                        Text('Add', style: GlobalStyles.pSize16),
                        const SizedBox(width: 4),
                        const Icon(Icons.add),
                      ],
                    ),
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(color: Colors.black),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  )
                : null, 
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17.0),
              child: _buildBody(model, context),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(ServiceApiVm model, BuildContext context) {
    if (model.isBusy) {
      return const Center(child: CircularProgressIndicator());
    }

    if (model.services == null || model.services!.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Service', style: GlobalStyles.pSize20.copyWith(
            fontWeight: FontWeight.bold
          ),),
          Padding(
            padding: const EdgeInsets.only(top: 78.0),
            child: Center(
              child: Column(
                
                children: [
                  SvgPicture.asset(SvgIcons.noServiceCreaated),
                  const SizedBox(height: 24),
                  Text(
                    'No Service',
                    style: GlobalStyles.pSize16.copyWith(
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    'You have not created any services yet, when you do they will be here',
                    textAlign: TextAlign.center,
                    style: GlobalStyles.pSize16,
                  ),
                const  SizedBox(height: 81,),
                  PrimaryButton(onPressed: (){
                     Navigator.pushNamed(context, RouteNames.createServicePage);
                  }, label: 'Create a service')
                ],
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Services',
          style: GlobalStyles.h25.copyWith(fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 40),
         Expanded(child: ListView.builder(
          itemCount: model.services!.length,
          itemBuilder: (context, index){
          return Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Container(
                
                padding: const EdgeInsets.all(16),
                width: 395,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF5FA),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.services![index].categoryName ?? '',
                      style: GlobalStyles.pSize20.copyWith(fontWeight: FontWeight.w500, color:Color(0xFF0B0C0C) ),
                    ),
                    const SizedBox(height: 32,),
                    Column(
                      children: List.generate(model.services![index].services!.length, (jindex){
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Text('${model.services![index].services![jindex].name}', style: GlobalStyles.pSize16,),
                            ),
                           const Expanded(child: SizedBox()),
                             Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Text('N${model.services![index].services![jindex].price}', style: GlobalStyles.pSize16,),
                            ),
                           const SizedBox(width: 8.0,),
                           const Icon(Icons.more_horiz_outlined)
                          ],
                        );
                      }),
                    )
                  ],
                ),
              ),
            );
         }))
      ],
    );
  }
}
