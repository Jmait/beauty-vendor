import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_svg/svg.dart';

class ServiceCategoryPage extends StatefulWidget {
  const ServiceCategoryPage({super.key, required this.incomingPayload});
  final BusinessSetupRequestBody incomingPayload;
  @override
  State<ServiceCategoryPage> createState() => _SignupPageStepFourState();
}

class _SignupPageStepFourState extends State<ServiceCategoryPage> {
  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: BaseViewModel<ServiceApiVm>(
            onModelReady: (model){
              WidgetsBinding.instance.addPostFrameCallback((c)=>model.getServiceCategories());
            },
            builder: (context, model, child) {
              if (model.isBusy) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              final serviceCategory = model.serviceCategoryData;
              return Padding(
                padding: const EdgeInsets.only(left: 17.0, right: 17.0),
                child: Stack(
                  alignment: AlignmentDirectional.bottomCenter,
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 33.0),
                            child: Text(
                              'Step 2/4',
                              style: GlobalStyles.pSize16.copyWith(
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          Text(
                            'Account setup',
                            style: GlobalStyles.pSize16.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(
                            height: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Text(
                              'What’s services do you offer?',
                              style: GlobalStyles.h3.copyWith(
                                fontSize: 25.92,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Text(
                              'Choose up to 3 related services',
                              style: GlobalStyles.pSize16,
                            ),
                          ),
                          Column(
                            children: List.generate(
                              model.serviceCategoryData!.length,
                              (index) => ServiceCategoriesCard(
                                image: '${serviceCategory![index].imagePath}',
                                onSelected: () {
                                  
                                  model.setSelectedService(
                                    serviceCategory![index].id.toString(),
                                  );
                                },
                                isSelected: model.selectedServices.contains(
                                  serviceCategory![index].id.toString(),
                                ),
                                serviceTitle:
                                    serviceCategory[index].service.toString(),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    PrimaryButton(
                      label: 'Next step',
                      onPressed: () {
                        BusinessSetupRequestBody payload =
                            BusinessSetupRequestBody(
                          businessName: widget.incomingPayload.businessName,
                          website: widget.incomingPayload.website,
                          serviceCategoryIds: model.selectedServices.toList(),
                        );
                        Navigator.pushNamed(
                          context,
                          RouteNames.businessAddressPage,
                          arguments: payload,
                        );
                      },
                    )
                  ],
                ),
              );
            }),
      ),
    );
  }
}

class ServiceCategoriesCard extends StatelessWidget {
  const ServiceCategoriesCard(
      {super.key,
      required this.serviceTitle,
      this.isSelected = false,
      required this.image,
      required this.onSelected});
  final String serviceTitle;
  final bool isSelected;
  final Function()? onSelected;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: GestureDetector(
        onTap: onSelected,
        child: Container(
          height: 116,
          width: 394,
          padding:
              const EdgeInsets.only(top: 22, right: 16, bottom: 22, left: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(
              color: isSelected ? Colors.black : const Color(0xFFABABAB),
            ),
          ),
          child: Row(
            children: [
              SafeSvgNetwork(url: image,errorWidget: Container(),),  
              const SizedBox(
                width: 24,
              ),
              Text(
                serviceTitle,
                style: GlobalStyles.pSize16.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}



class SafeSvgNetwork extends StatefulWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget placeholder;
  final Widget errorWidget;

   SafeSvgNetwork({
    Key? key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.placeholder = const CircularProgressIndicator(),
    this.errorWidget = const Icon(Icons.error),
  }) : super(key: key);

  @override
  State<SafeSvgNetwork> createState() => _SafeSvgNetworkState();
}

class _SafeSvgNetworkState extends State<SafeSvgNetwork> {
  final Dio dio =  Dio();
    late final Future<Widget> _svgFuture;
  
  Future<Widget> _loadSvg() async {
    print('i rebuild');
    try {
      final response = await dio.get(widget.url);
      if (response.statusCode == 200) {
        return SvgPicture.string(
          response.data,
          width: widget.width,
          height: widget.height,
          fit: widget.fit,
        );
      } else {
        return widget.errorWidget;
      }
    } catch (_) {
      return widget.errorWidget;
    }
  }
 @override
  void initState() {
    super.initState();
    _svgFuture = _loadSvg(); 
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _svgFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return widget.placeholder;
        } else if (snapshot.hasData) {
          return snapshot.data!;
        } else {
          return widget.errorWidget;
        }
      },
    );
  }
}
