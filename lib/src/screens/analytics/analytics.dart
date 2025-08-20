import 'package:beauty_connect_vendor/constants/styles.dart';

import 'package:beauty_connect_vendor/core/viewModels/analytics_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/review_vm/review_vm.dart';
import 'package:beauty_connect_vendor/src/widgets/widgets.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
          title: Text(
            'Analytics',
            style: GlobalStyles.h25.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        body: BaseViewModel<AnalyticsViewModel>(onModelReady: (model) {
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            if (globalBusinessId != null&&globalBusinessId!.isNotEmpty) {
              model.getDashboardStats(globalBusinessId.toString());
            }
          });
        }, builder: (context, model, child) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 40.0, bottom: 10, right: 16.0, left: 16.0),
              child: BaseViewModel<AnalyticsViewModel>(
                  builder: (context, model, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: AnalyticsCards(
                            analyticsTitle: 'Total Views',
                            analyticsMetrics:
                                '${model.dashBoardStat?.data?.totalViews ?? 0}',
                            metricPercentage: '18',
                            textColor: model.currentCard == CardName.views.name
                                ? Colors.white
                                : Colors.black,
                            onTap: () => model.setCurrentCard = CardName.views,
                            color: model.currentCard == CardName.views.name
                                ? const Color(0xFF031624)
                                : const Color(0xffF4F4F4),
                          ),
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: AnalyticsCards(
                            analyticsTitle: 'Total Bookings',
                            analyticsMetrics:
                                '${model.dashBoardStat?.data?.totalBooking ?? 0}',
                            metricPercentage: '7',
                            textColor:
                                model.currentCard == CardName.bookings.name
                                    ? Colors.white
                                    : Colors.black,
                            onTap: () =>
                                model.setCurrentCard = CardName.bookings,
                            color: model.currentCard == CardName.bookings.name
                                ? const Color(0xFF031624)
                                : const Color(0xffF4F4F4),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: AnalyticsCards(
                            analyticsTitle: 'Average Ratings',
                            analyticsMetrics:
                                '${model.dashBoardStat?.data?.averageRating ?? 0}',
                            metricPercentage: '18',
                            isRatingCard: true,
                            onTap: () =>
                                model.setCurrentCard = CardName.ratings,
                            color: model.currentCard == CardName.ratings.name
                                ? const Color(0xFF031624)
                                : const Color(0xffF4F4F4),
                            textColor:
                                model.currentCard == CardName.ratings.name
                                    ? Colors.white
                                    : Colors.black,
                          ),
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: AnalyticsCards(
                            analyticsTitle: 'Total Revenue',
                            analyticsMetrics:
                                '${model.dashBoardStat?.data?.totalBooking ?? 0}',
                            metricPercentage: '7',
                            textColor:
                                model.currentCard == CardName.revenue.name
                                    ? Colors.white
                                    : Colors.black,
                            onTap: () =>
                                model.setCurrentCard = CardName.revenue,
                            color: model.currentCard == CardName.revenue.name
                                ? const Color(0xFF031624)
                                : const Color(0xffF4F4F4),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 72,
                    ),
                    Text(
                      model.currentCard == CardName.bookings.name
                          ? 'Total Bookings'
                          : model.currentCard == CardName.views.name
                              ? 'Total Views'
                              : model.currentCard == CardName.revenue.name
                                  ? 'Total Revenue'
                                  : 'Average Ratings',
                      style: GlobalStyles.pSize16.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    model.currentCard == CardName.views.name
                        ? BaseViewModel<AnalyticsApiVm>(onModelReady: (model) {
                            print('nah views');
                            WidgetsBinding.instance
                                .addPostFrameCallback((timeStamp) {
                               if (globalBusinessId!=null&&globalBusinessId!.isNotEmpty) {
                                 model.viewsBarStats('$globalBusinessId');
                               }
                            });
                          }, builder: (context, model, child) {
                            if (model.isBusy) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }
                            return AnalyticsChart(
                              barFourToY: double.parse(
                                  '${model.chartModel?.data!.data?.april01 ?? 0}'),
                              barOneToY: double.parse(
                                  '${model.chartModel?.data!.data?.january01 ?? 0}'),
                              barThreeToY: double.parse(
                                  '${model.chartModel?.data!.data?.march01 ?? 0}'),
                              barTwoToY: double.parse(
                                  '${model.chartModel?.data!.data?.february01 ?? 0}'),
                            );
                          })
                        : model.currentCard == CardName.bookings.name
                            ? BaseViewModel<AnalyticsApiVm>(
                                onModelReady: (model) {
                                print('you called me');
                                WidgetsBinding.instance
                                    .addPostFrameCallback((timeStamp) {
                                    if (globalBusinessId!=null&&globalBusinessId!.isNotEmpty) {
                                      model.bookingBarStats('$globalBusinessId');
                                    }
                                });
                              }, builder: (context, model, child) {
                                return const AnalyticsChart(
                                  barFourToY: 20,
                                  barOneToY: 5,
                                  barThreeToY: 15,
                                  barTwoToY: 10,
                                );
                              })
                            : model.currentCard == CardName.ratings.name
                                ? BaseViewModel<AnalyticsViewModel>(
                                    onModelReady: (model) {
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((timeStamp) {
                                        if (globalBusinessId!=null&&globalBusinessId!.isNotEmpty) {
                                          model
                                          .ratingsBarStats('$globalBusinessId');
                                        }
                                    });
                                  }, builder: (context, model, child) {
                                    return const AnalyticsChart(
                                      barFourToY: 5,
                                      barOneToY: 1,
                                      barThreeToY: 2,
                                      barTwoToY: 3,
                                    );
                                  })
                                : BaseViewModel<AnalyticsViewModel>(
                                    onModelReady: (model) {
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((timeStamp) {
                                        if (globalBusinessId!=null&&globalBusinessId!.isNotEmpty) {
                                          model.revenuneBarStats(
                                          '$globalBusinessId');
                                        }
                                    });
                                  }, builder: (context, model, child) {
                                    return const AnalyticsChart(
                                      barFourToY: 15000000,
                                      barOneToY: 1000000,
                                      barThreeToY: 500000,
                                      barTwoToY: 250000,
                                    );
                                  })
                  ],
                );
              }),
            ),
          );
        }),
      ),
    );
  }
}

class AnalyticsChart extends StatelessWidget {
  const AnalyticsChart(
      {super.key,
      required this.barOneToY,
      required this.barTwoToY,
      required this.barThreeToY,
      required this.barFourToY});
  final double barOneToY;
  final double barTwoToY;
  final double barThreeToY;
  final double barFourToY;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 235,
      width: 358,
      child: BarChart(
        BarChartData(
            alignment: BarChartAlignment.spaceEvenly,
            borderData: FlBorderData(
              border: const Border(
                left: BorderSide(
                  color: Color(0xFFABABAB),
                ),
                bottom: BorderSide(
                  color: Color(0xFFABABAB),
                ),
              ),
            ),
            titlesData: const FlTitlesData(
                topTitles: AxisTitles(
                  axisNameSize: 0,
                  drawBelowEverything: false,
                  sideTitles: SideTitles(
                    showTitles: false,
                  ),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles:
                    AxisTitles(sideTitles: SideTitles(showTitles: false))),
            gridData: const FlGridData(show: false),
            groupsSpace: 51,
            barGroups: [
              BarChartGroupData(x: 10, barRods: [
                BarChartRodData(
                  toY: barOneToY,
                  width: 35,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                )
              ]),
              BarChartGroupData(x: 9, barRods: [
                BarChartRodData(
                  toY: barTwoToY,
                  width: 35,
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
              ]),
              BarChartGroupData(x: 9, barRods: [
                BarChartRodData(
                  toY: barThreeToY,
                  width: 35,
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                )
              ]),
              BarChartGroupData(x: 9, barRods: [
                BarChartRodData(
                  toY: barFourToY,
                  width: 35,
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                )
              ]),
            ]),

        swapAnimationDuration: const Duration(milliseconds: 150), // Optional
        swapAnimationCurve: Curves.linear, // Optional
      ),
    );
  }
}
