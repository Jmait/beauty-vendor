import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/src/screens/auth/signup/personal_details.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';

class AddSocialMediaPage extends StatelessWidget {
  const AddSocialMediaPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    'Add social media',
                    style: GlobalStyles.h3.copyWith(
                      fontSize: 25.92,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    'Add your company social media links for sharing with clients',
                    style: GlobalStyles.pSize16,
                  ),
                ),
                PrimaryFormWithLabel(
                  label: 'Business name',
                  hintText: 'e.g Beauty connects',
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryFormWithLabel(
                  label: 'Website(Optional)',
                  hintText: 'www.yoursite.com',
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 203,
                ),
                const Divider(),
                const SizedBox(
                  height: 8,
                ),
                PrimaryButton(onPressed: () {}, label: 'Save')
              ],
            ),
          ),
        ),
      ),
    );
  }
}
