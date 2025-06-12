import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/src/screens/auth/signup/personal_details.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';

class BusinessAddressPage extends StatelessWidget {
  const BusinessAddressPage({super.key, required this.data});
  final BusinessSetupRequestBody data;
  @override
  Widget build(BuildContext context) {
    String? address;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 17.0, right: 17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 33.0),
                  child: Text(
                    'Step 3/4',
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
                    'Where’s your business located?',
                    style: GlobalStyles.h3.copyWith(
                      fontSize: 25.92,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    'This is where your business located and where your clients will be able to find you',
                    style: GlobalStyles.pSize16,
                  ),
                ),
                PrimaryFormWithLabel(
                  label: 'Address line 1',
                  hintText: 'Enter your address',
                  onChanged: (v) {
                    address = v;
                    print(address);
                  },
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.3,
                ),
                const Divider(),
                const SizedBox(
                  height: 8,
                ),
                PrimaryButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        RouteNames.businessHoursPage,
                        arguments: BusinessSetupRequestBody(
                          businessName: data.businessName,
                          website: data.website,
                          serviceCategoryIds: data.serviceCategoryIds,
                          address: {
                            'place': address,
                            'lat': 0,
                            'lng': 0,
                          },
                        ),
                      );
                    },
                    label: 'Next Step')
              ],
            ),
          ),
        ),
      ),
    );
  }
}
