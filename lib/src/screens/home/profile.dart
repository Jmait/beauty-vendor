import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/screens/auth/login/login_page.dart';
import 'package:beauty_connect_vendor/src/screens/home/edit_profile.dart';
import 'package:beauty_connect_vendor/src/screens/notifications/activity/appointment.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 46),
          child: BaseViewModel<AuthViewModel>(
              onModelReady: (model) => model.profile(),
              builder: (context, model, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: LoggedInUserImagePlaceholder(),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, RouteNames.editProfilePage,
                                  arguments: UserProfileDetails(
                                    firstName: model.firstName,
                                    lastName: model.lastName,
                                    email: model.email,
                                    phoneNumber: model.phone,
                                  ));
                            },
                            child: Text(
                              'Edit Profile',
                              style: GlobalStyles.pSize16.copyWith(
                                fontWeight: FontWeight.w400,
                                color: GlobalStyles.primaryColorOne,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: const SizedBox(
                              height: 24,
                              width: 24,
                              child: Icon(
                                Icons.arrow_forward_ios,
                                color: GlobalStyles.primaryColorOne,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 75.5,
                    ),
                    ProfileMoreCard(
                      onTap: () {
                        Navigator.pushNamed(
                            context, RouteNames.serviceListPage);
                      },
                      cardTitle: 'Catalogue',
                      svgIcons: SvgIcons.book,
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    ProfileMoreCard(
                      onTap: () {
                        Navigator.pushNamed(context, RouteNames.myReviewsPage);
                      },
                      cardTitle: 'Reviews',
                      svgIcons: SvgIcons.heart,
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    ProfileMoreCard(
                      onTap: () {
                        Navigator.pushNamed(context, RouteNames.settingsPage);
                      },
                      cardTitle: 'Settings',
                      svgIcons: SvgIcons.setting,
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    ProfileMoreCard(
                      onTap: () {
                        Navigator.pushNamed(
                            context, RouteNames.feedbackSupportPage);
                      },
                      cardTitle: 'Feedback and Support',
                      svgIcons: SvgIcons.message,
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    ProfileMoreCard(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginPage()),
                            (route) => false);
                      },
                      cardTitle: 'Logout',
                      svgIcons: SvgIcons.logout,
                      isLogout: true,
                    ),
                  ],
                );
              }),
        ),
      ),
    );
  }
}

class ProfileMoreCard extends StatelessWidget {
  const ProfileMoreCard(
      {super.key,
      required this.cardTitle,
      this.isLogout = false,
      this.onTap,
      this.fontWeight,
      required this.svgIcons});
  final String cardTitle;
  final String svgIcons;
  final Function()? onTap;
  final bool isLogout;
  final FontWeight? fontWeight;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(svgIcons),
              const SizedBox(
                width: 8.0,
              ),
              Text(
                cardTitle,
                style: GlobalStyles.pSize16.copyWith(
                    fontWeight: fontWeight ?? FontWeight.w500,
                    color:
                        isLogout ? GlobalStyles.primaryColorOne : Colors.black),
              ),
              const Expanded(child: SizedBox()),
              const SizedBox(
                height: 24,
                width: 24,
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 15.5,
          ),
          Divider(),
        ],
      ),
    );
  }
}
