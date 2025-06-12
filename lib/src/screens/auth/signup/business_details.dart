import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/src/screens/auth/signup/personal_details.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';

class BusinessDetailsPage extends StatelessWidget {
  const BusinessDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    String? businessName;
    String? website;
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
                    'Step 1/4',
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
                    'What’s your business name?',
                    style: GlobalStyles.h3.copyWith(
                      fontSize: 25.92,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    'This is the brand name your clients will see when searching for you ',
                    style: GlobalStyles.pSize16,
                  ),
                ),
                PrimaryFormWithLabel(
                  label: 'Business name',
                  hintText: 'e.g Beauty connects',
                  onChanged: (v) {
                    businessName = v;
                  },
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryFormWithLabel(
                  label: 'Website(Optional)',
                  hintText: 'www.yoursite.com',
                  onChanged: (v) {
                    website = v;
                  },
                ),
                const SizedBox(
                  height: 203,
                ),
                const Divider(),
                const SizedBox(
                  height: 8,
                ),
                PrimaryButton(
                  onPressed: () {
                    if (businessName != null) {
                      Navigator.pushNamed(
                        context,
                        RouteNames.serviceCategory,
                        arguments: BusinessSetupRequestBody(
                          businessName: businessName,
                          website: website,
                        ),
                      );
                    }
                  },
                  label: 'Next Step',
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
