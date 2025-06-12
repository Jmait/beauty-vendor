import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/viewModels/analytics_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/page_navigation_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_vendor/src/screens/home/setup_guide.dart';
import 'package:beauty_connect_vendor/src/screens/notifications/activity/appointment.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel =
        Provider.of<PageNavigationViewModel>(context, listen: false);
    return SafeArea(
      child: Scaffold(
        body: BaseViewModel<AuthViewModel>(onModelReady: (model) async {
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            model.profile();
          });
        }, builder: (context, model, child) {
          if (model.isBusy) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (calculateCompletionPercentage(
                        businessDataFromProfile: model.business) <
                    100)
                  BaseViewModel<ServiceApiVm>(onModelReady: (model) {
                    if (globalBusinessId != null) {
                      model.getMyBusinessDetails('$globalBusinessId');
                      return;
                    }
                  }, builder: (context, model, child) {
                    return GestureDetector(
                      onTap: () {
                        print('hello');
                        Navigator.pushNamed(context, RouteNames.setupGuidePage);
                      },
                      child: Container(
                        width: double.infinity,
                        height: 81,
                        decoration: const BoxDecoration(
                          gradient: GlobalStyles.primaryLinearGradientColor,
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 57,
                              width: 57,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                border: Border.all(
                                  color: Colors.white,
                                ),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(50),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  '${calculateCompletionPercentage(model: model.businessDetailsModel)}%',
                                  style: GlobalStyles.pSize16.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 16,
                            ),
                            Text(
                              'Complete your setup',
                              style: GlobalStyles.pSize16.copyWith(
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const Expanded(child: SizedBox()),
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Icon(
                                size: 24.0,
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    right: 16.0,
                    top: 16.0,
                  ),
                  child: BaseViewModel<AnalyticsViewModel>(
                      onModelReady: (model) async {
                    if (globalBusinessId != null) {
                      await model
                          .getDashboardStats(globalBusinessId.toString());
                    }
                  }, builder: (context, model, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            BusinessnPerformanceCard(
                              label: 'Views',
                              icon: SvgIcons.eye,
                              value:
                                  '${model.dashBoardStat?.data?.totalViews ?? 0}',
                            ),
                            const SizedBox(
                              width: 16.0,
                            ),
                            BusinessnPerformanceCard(
                              label: 'Bookings',
                              icon: SvgIcons.eye,
                              value:
                                  '${model.dashBoardStat?.data?.totalBooking ?? 0}',
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 16.0,
                          ),
                          child: Row(
                            children: [
                              BusinessnPerformanceCard(
                                label: 'Ratings',
                                icon: SvgIcons.starColored,
                                value:
                                    '${model.dashBoardStat?.data?.totalViews ?? 0}',
                              ),
                              const SizedBox(
                                width: 16.0,
                              ),
                              BusinessnPerformanceCard(
                                label: 'Revenue',
                                icon: SvgIcons.money,
                                value:
                                    '${model.dashBoardStat?.data?.totalRevenue ?? 0}',
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    top: 72.0,
                    bottom: 32.0,
                  ),
                  child: Text(
                    'Upcoming Appointments',
                    style: GlobalStyles.pSize16,
                  ),
                ),
                BaseViewModel<ActivitiesVm>(onModelReady: (model) {
                  WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                    model.userActivities('PENDING');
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
                  return Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height,
                        child: ListView.builder(
                            itemCount: model.activitiesList!.length,
                            itemBuilder: (_, i) {
                              final activity = model.activitiesList?[i];
                              String dateString = '${activity?.startTime}';
                              DateTime dateTime = DateTime.parse(dateString);
                              String dayName =
                                  DateFormat('dd').format(dateTime);
                              String month =
                                  DateFormat('MMMM').format(dateTime);
                              String time =
                                  DateFormat('h:mm a').format(dateTime);
                              return Padding(
                                padding: const EdgeInsets.only(
                                    bottom: 16.0, left: 24, right: 24.0),
                                child: AppointmentCard(
                                  time: time,
                                  customerName: activity?.user?.firstName,
                                  lastName: activity?.user?.lastName,
                                  imageUrl: activity?.user?.image,
                                  month: month,
                                  serviceName: activity?.service!.name,
                                  day: dayName,
                                  businessName: activity?.business?.name,
                                  onTap: () {},
                                  status: '${activity?.status}',
                                ),
                              );
                            }),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: InkWell(
                          onTap: () {
                            viewModel.setCurrentIndex = 2;
                          },
                          child: Text(
                            'View appointments →',
                            style: GlobalStyles.pSize16.copyWith(
                              color: const Color(0xFFDD137B),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      )
                    ],
                  );
                }),
              ],
            ),
          );
        }),
      ),
    );
  }
}

// class AppointmentCard extends StatelessWidget {
//   const AppointmentCard({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Container(
//         height: 112,
//         width: 396,
//         padding: EdgeInsets.only(
//           left: 16.0,
//           right: 16.0,
//           top: 16.0,
//         ),
//         decoration: BoxDecoration(
//           border: Border.all(
//             color: const Color(0xFFABABAB),
//           ),
//           borderRadius: BorderRadius.circular(
//             16.0,
//           ),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(
//               height: 80,
//               width: 80,
//               child: CircleAvatar(),
//             ),
//             const SizedBox(
//               width: 12,
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Full Body wax',
//                   style: GlobalStyles.pSize16.copyWith(
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 16.0,
//                 ),
//                 Text(
//                   '10:00 am Tue 3 Oct for Ayo',
//                   style: GlobalStyles.pSize16
//                       .copyWith(color: const Color(0xFF4A4A4A)),
//                 )
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

class BusinessnPerformanceCard extends StatelessWidget {
  const BusinessnPerformanceCard(
      {super.key,
      required this.label,
      required this.icon,
      required this.value});
  final String label;
  final String icon;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 99,
        width: 190,
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          top: 16.0,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFF8C8C8C)),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  label,
                  style: GlobalStyles.pSize16,
                ),
                const Expanded(child: SizedBox()),
                SvgPicture.asset(icon)
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            Text(
              value,
              style: GlobalStyles.pSize20.copyWith(
                fontSize: 24.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
