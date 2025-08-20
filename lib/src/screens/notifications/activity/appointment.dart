import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  late PageController _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BaseViewModel<ActivitiesVm>(builder: (context, aVm, child) {
          return Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCustomHeader(),
                const SizedBox(
                  height: 32,
                ),
                Container(
                  height: 55,
                  width: 396,
                  // padding: EdgeInsets.only(left: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: const Color(0xFFE6E7E6),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(children: [
                      AppointmentStatusSwipe(
                        statusText: 'Upcoming',
                        onTap: () {
                          _controller.animateToPage(
                            0,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                          aVm.setCurrentPage(0);
                        },
                        isCurrent: aVm.currentPage == 0 ? true : false,
                      ),
                      AppointmentStatusSwipe(
                        statusText: 'Finished',
                        onTap: () {
                          aVm.setCurrentPage(1);
                          _controller.animateToPage(
                            1,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        isCurrent: aVm.currentPage == 1 ? true : false,
                      ),
                      AppointmentStatusSwipe(
                        onTap: () {
                          aVm.setCurrentPage(2);
                          _controller.animateToPage(
                            2,
                            duration: const Duration(
                              milliseconds: 300,
                            ),
                            curve: Curves.easeInOut,
                          );
                        },
                        statusText: 'Canceled',
                        isCurrent: aVm.currentPage == 2 ? true : false,
                      ),
                    ]),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                Expanded(
                  child: PageView(
                    controller: _controller,
                    padEnds: false,
                    onPageChanged: (v) {
                      print(aVm.currentPage);
                      aVm.setCurrentPage(v);
                    },
                    children: [
                      userAppointments('PENDING'),
                      userAppointments('FINISHED'),
                      userAppointments('CANCELED'),
                    ],
                  ),
                )
              ],
            ),
          );
        }),
      ),
    );
  }
}

class AppCustomHeader extends StatelessWidget {
  const AppCustomHeader({
    super.key,
    this.title,
    this.image,
  });
  final String? title;
  final String? image;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title ?? 'Appointments',
          style: GlobalStyles.h16.copyWith(
            fontWeight: FontWeight.w400,
          ),
        ),
        const Expanded(
          child: SizedBox(),
        ),
        GestureDetector(
          onTap: () {
            // Navigator.pushNamed(context, RouteNames.myProfile);
          },
          child: globalImageUrl != null && globalImageUrl!.isNotEmpty
              ? Align(
                  alignment: AlignmentDirectional.topEnd,
                  child: ProfileImage(
                    imageUrl: globalImageUrl ?? image,
                  ),
                )
              : LoggedInUserImagePlaceholder(),
        ),
      ],
    );
  }
}

class AppointmentStatusSwipe extends StatelessWidget {
  const AppointmentStatusSwipe(
      {super.key,
      required this.statusText,
      required this.isCurrent,
      this.onTap});
  final String statusText;
  final bool isCurrent;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 50,
          width: 119,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: isCurrent
                  ? const Color(0xFF031624)
                  : const Color(0xFFE6E7E6)),
          child: Center(
            child: Text(
              statusText,
              style: GlobalStyles.pSize16.copyWith(
                color: isCurrent ? Colors.white : const Color(0xFF4A4A4A),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppointmentCard extends StatelessWidget {
  const AppointmentCard(
      {super.key,
      this.businessName,
      required this.status,
      this.month,
      this.onTap,
      this.day,
      this.imageUrl,
      this.lastName,
      this.time,
      this.customerName,
      this.serviceName});
  final Function()? onTap;
  final String status;
  final String? time;
  final String? serviceName;
  final String? businessName;
  final String? month;
  final String? day;
  final String? customerName;
  final String? imageUrl;
  final String? lastName;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 118,
        width: 394,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFABABAB)),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Row(
          children: [
            LoggedInUserImagePlaceholder(
              imageUrl: imageUrl,
              placeHolder: '${customerName![0]}${lastName![0]}',
            ),
            const SizedBox(
              width: 24.0,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '$serviceName',
                      style: GlobalStyles.pSize16.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    Container(
                      color: status == 'PENDING'
                          ? const Color(0xFFE0FCDB)
                          : status == 'FINISHED'
                              ? const Color(0xFF3F403F)
                              : const Color(0xFF840B0B),
                      child: Text(
                        status,
                        style: GlobalStyles.pSize12.copyWith(
                          fontWeight: FontWeight.w500,
                          color: status == 'PENDING'
                              ? const Color(0xFF247117)
                              : status == 'FINISHED'
                                  ? const Color(0xFFE7E7E7)
                                  : const Color(0xFFFFCECE),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                Text(
                  '$time $day $month for $customerName',
                  style: GlobalStyles.pSize16,
                  overflow: TextOverflow.ellipsis,
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AppointmentEmptyStateCard extends StatelessWidget {
  const AppointmentEmptyStateCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SvgPicture.asset(
            SvgIcons.comingSoon,
            height: 150,
          ),
        ),
        Text(
          'No Appointments Yet',
          style: GlobalStyles.pSize20.copyWith(
            fontSize: 21,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        SizedBox(
          width: 350,
          height: 48,
          child: Text(
            'Your upcoming and past appointments will appear here when you book',
            style: GlobalStyles.pSize16.copyWith(
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

Widget userAppointments(String status) {
  return BaseViewModel<ActivitiesVm>(onModelReady: (model) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        if (globalBusinessId!=null&&globalBusinessId!.isNotEmpty) {
         model.userActivities(status); 
        }
    });
  }, builder: (context, model, child) {
    if (model.isBusy) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    if (model.activitiesList!.isEmpty) {
      return const SingleChildScrollView(
        child: AppointmentEmptyStateCard(),
      );
    }
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: ListView.builder(
          itemCount: model.activitiesList!.length,
          itemBuilder: (_, i) {
            final activity = model.activitiesList?[i];
            String dateString = '${activity?.startTime}';
            DateTime dateTime = DateTime.parse(dateString);
            String? firstName = activity?.user?.firstName;
            String? lastName = activity?.user?.lastName;
            String dayName = DateFormat('dd').format(dateTime);
            String month = DateFormat('MMMM').format(dateTime);
            String time = DateFormat('h:mm a').format(dateTime);
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: AppointmentCard(
                time: time,
                month: month,
                serviceName: activity?.service!.name,
                day: dayName,
                lastName: lastName,
                imageUrl: activity?.user?.image,
                customerName: firstName,
                businessName: activity?.business?.name,
                onTap: () {
                  //start a chat with the vendor
                },
                status: '${activity?.status}',
              ),
            );
          }),
    );
  });
}

class LoggedInUserImagePlaceholder extends StatelessWidget {
  const LoggedInUserImagePlaceholder(
      {super.key, this.imageUrl, this.placeHolder});
  final String? imageUrl;
  final String? placeHolder;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      width: 46,
      child: Center(
        child: Text(
          '${placeHolder ?? userInitials}',
          style: GlobalStyles.pSize20.copyWith(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      decoration: BoxDecoration(
        gradient: GlobalStyles.primaryLinearGradientColor,
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}

class ProfileImage extends StatelessWidget {
  const ProfileImage({
    super.key,
    this.imageUrl,
    this.height,
    this.width,
  });
  final String? imageUrl;
  final double? height;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: imageUrl.toString(),
        height: height ?? 32,
        width: width ?? 32,
        fit: BoxFit.cover,
        errorWidget: (context, url, error) => LoggedInUserImagePlaceholder(),
      ),
    );
  }
}
