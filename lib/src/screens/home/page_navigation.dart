import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/viewModels/page_navigation_vm.dart';
import 'package:beauty_connect_vendor/src/screens/analytics/analytics.dart';
import 'package:beauty_connect_vendor/src/screens/chats/contacts.dart';

import 'package:beauty_connect_vendor/src/screens/home/home.dart';
import 'package:beauty_connect_vendor/src/screens/home/profile.dart';
import 'package:beauty_connect_vendor/src/screens/notifications/activity/appointment.dart';
import 'package:beauty_connect_vendor/src/screens/notifications/notifications_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class PageNavigation extends StatelessWidget {
  const PageNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<PageNavigationViewModel>(context);
    const List<Widget> pages = [
      HomePage(),
      AnalyticsPage(),
      AppointmentPage(),
      ChatContactPage(),
      ProfilePage()
    ];
    final int pageIndex = viewModel.currentIndex;
    return SafeArea(
      child: Scaffold(
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(
                bottom: 30.0, top: 30, left: 40, right: 40),
            child: IndexedStack(
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        viewModel.setCurrentIndex = 0;
                      },
                      child: SvgPicture.asset(
                        colorFilter: ColorFilter.mode(
                          viewModel.currentIndex == 0
                              ? GlobalStyles.primaryColorOne
                              : Colors.white,
                          BlendMode.modulate,
                        ),
                        SvgIcons.home,
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                    InkWell(
                      onTap: () {
                        viewModel.setCurrentIndex = 1;
                      },
                      child: SvgPicture.asset(
                        viewModel.currentIndex == 1
                            ? SvgIcons.analyticsColored
                            : SvgIcons.analytics,
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                    InkWell(
                      onTap: () {
                        viewModel.setCurrentIndex = 2;
                      },
                      child: SvgPicture.asset(
                        SvgIcons.appointment,
                        colorFilter: ColorFilter.mode(
                          viewModel.currentIndex == 2
                              ? GlobalStyles.primaryColorOne
                              : Colors.grey,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                    InkWell(
                      onTap: () {
                        viewModel.setCurrentIndex = 3;
                      },
                      child: SvgPicture.asset(
                        viewModel.currentIndex == 3
                            ? SvgIcons.chatColored
                            : SvgIcons.chat,
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                    InkWell(
                      onTap: () {
                        viewModel.setCurrentIndex = 4;
                      },
                      child: SvgPicture.asset(
                        viewModel.currentIndex == 4
                            ? SvgIcons.moreColored
                            : SvgIcons.more,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          body: pages.elementAt(pageIndex)),
    );
  }
}
