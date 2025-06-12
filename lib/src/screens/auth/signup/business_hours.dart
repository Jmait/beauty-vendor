import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_vendor/src/screens/screens.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:beauty_connect_vendor/src/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class BusinessHoursPage extends StatefulWidget {
  const BusinessHoursPage({super.key, required this.payload});
  final BusinessSetupRequestBody payload;
  @override
  State<BusinessHoursPage> createState() => _SignupPageStepFourState();
}

class _SignupPageStepFourState extends State<BusinessHoursPage> {
  Set<String> selectedDays = {
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday'
  };
  List<BusinessAvailability> availability = [
    BusinessAvailability(
      'Monday',
      TimeOfDay.now(),
      TimeOfDay.now(),
      true,
    ),
    BusinessAvailability(
      'Tuesday',
      TimeOfDay.now(),
      TimeOfDay.now(),
      true,
    ),
    BusinessAvailability(
      'Wednesday',
      TimeOfDay.now(),
      TimeOfDay.now(),
      true,
    ),
    BusinessAvailability(
      'Thursday',
      TimeOfDay.now(),
      TimeOfDay.now(),
      true,
    ),
    BusinessAvailability(
      'Friday',
      TimeOfDay.now(),
      TimeOfDay.now(),
      true,
    ),
    BusinessAvailability(
      'Saturday',
      TimeOfDay.now(),
      TimeOfDay.now(),
      true,
    ),
    BusinessAvailability(
      'Sunday',
      TimeOfDay.now(),
      TimeOfDay.now(),
      false,
    ),
  ];
  void toggleSelection(String serviceTitle) {
    setState(() {
      if (selectedDays.contains(serviceTitle)) {
        selectedDays.remove(serviceTitle);
        availability.remove(
          BusinessAvailability(
            serviceTitle,
            TimeOfDay.now(),
            TimeOfDay.now(),
            true,
          ),
        );
      } else {
        selectedDays.add(serviceTitle);
        availability.add(
          BusinessAvailability(
            serviceTitle,
            TimeOfDay.now(),
            TimeOfDay.now(),
            true,
          ),
        );
      }
    });
  }

  TimeOfDay openingTime = TimeOfDay.now();
  TimeOfDay closingTime = TimeOfDay.now();

  TimeOfDay mondOpening = TimeOfDay.now();
  TimeOfDay mondClosing = TimeOfDay.now();
  TimeOfDay tueOpening = TimeOfDay.now();
  TimeOfDay tueClosing = TimeOfDay.now();
  TimeOfDay wedOpening = TimeOfDay.now();
  TimeOfDay wedClosing = TimeOfDay.now();
  TimeOfDay friOpening = TimeOfDay.now();
  TimeOfDay friClosing = TimeOfDay.now();
  TimeOfDay satOpening = TimeOfDay.now();
  TimeOfDay satClosing = TimeOfDay.now();
  TimeOfDay sunOpening = TimeOfDay.now();
  TimeOfDay sunClosing = TimeOfDay.now();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 17.0, right: 17.0),
          child: SingleChildScrollView(child:
              BaseViewModel<ServiceApiVm>(builder: (context, model, child) {
            return Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 33.0),
                      child: Text(
                        'Step 4/4',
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
                        'What are your business hours?',
                        style: GlobalStyles.h3.copyWith(
                          fontSize: 25.92,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 48.0),
                      child: Text(
                        'When can clients book with you',
                        style: GlobalStyles.pSize16,
                      ),
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Sunday',
                      isActive: selectedDays.contains('Sunday'),
                      onChanged: (v) => toggleSelection('Sunday'),
                      onHourSelected: () {
                        if (selectedDays.contains('Sunday')) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: sunClosing,
                                    openingTime: sunOpening,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: sunOpening,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            sunOpening = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek == 'Sunday')
                                                .from = sunOpening;
                                          });
                                        }
                                      });
                                    },
                                    onSaved: () {
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    onClosingTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: sunClosing,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            sunClosing = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek == 'Sunday')
                                                .to = sunClosing;
                                          });
                                        }
                                      });
                                    },
                                  );
                                });
                              });
                        } else {
                          ToastUtil.showToast(
                            context,
                            'Your availability is off',
                          );
                        }
                      },
                      from: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Sunday')
                          .from!
                          .format(context),
                      to: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Sunday')
                          .to!
                          .format(context),
                      paddingRed: -3,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Monday',
                      isActive: selectedDays.contains('Monday'),
                      onChanged: (v) => toggleSelection('Monday'),
                      onHourSelected: () {
                        if (selectedDays.contains('Monday')) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: mondClosing,
                                    openingTime: mondOpening,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: mondOpening,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            mondOpening = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek == 'Monday')
                                                .from = mondOpening;
                                          });
                                        }
                                      });
                                    },
                                    onSaved: () {
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    onClosingTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: mondClosing,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            mondClosing = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek == 'Monday')
                                                .to = mondClosing;
                                          });
                                        }
                                      });
                                    },
                                  );
                                });
                              });
                        } else {
                          ToastUtil.showToast(
                            context,
                            'Your availability is off',
                          );
                        }
                      },
                      from: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Monday')
                          .from!
                          .format(context),
                      to: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Monday')
                          .to!
                          .format(context),
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Tuesday',
                      isActive: selectedDays.contains('Tuesday'),
                      onChanged: (v) => toggleSelection('Tuesday'),
                      onHourSelected: () {
                        if (selectedDays.contains('Tuesday')) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: tueClosing,
                                    openingTime: tueOpening,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: tueOpening,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            tueOpening = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek == 'Tuesday')
                                                .from = tueOpening;
                                          });
                                        }
                                      });
                                    },
                                    onSaved: () {
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    onClosingTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: tueClosing,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            tueClosing = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek == 'Tuesday')
                                                .to = tueClosing;
                                          });
                                        }
                                      });
                                    },
                                  );
                                });
                              });
                        } else {
                          ToastUtil.showToast(
                            context,
                            'Your availability is off',
                          );
                        }
                      },
                      from: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Tuesday')
                          .from!
                          .format(context),
                      to: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Tuesday')
                          .to!
                          .format(context),
                      paddingRed: 4,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Wednesday',
                      isActive: selectedDays.contains('Wednesday'),
                      onChanged: (v) => toggleSelection('Wednesday'),
                      onHourSelected: () {
                        if (selectedDays.contains('Wednesday')) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: wedClosing,
                                    openingTime: wedOpening,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: wedOpening,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            wedOpening = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek ==
                                                    'Wednesday')
                                                .from = wedOpening;
                                          });
                                        }
                                      });
                                    },
                                    onSaved: () {
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    onClosingTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: wedClosing,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            wedClosing = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek ==
                                                    'Wednesday')
                                                .to = wedClosing;
                                          });
                                        }
                                      });
                                    },
                                  );
                                });
                              });
                        } else {
                          ToastUtil.showToast(
                            context,
                            'Your availability is off',
                          );
                        }
                      },
                      from: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Wednesday')
                          .from!
                          .format(context),
                      to: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Wednesday')
                          .to!
                          .format(context),
                      paddingRed: 28,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Thursday',
                      onHourSelected: () {
                        if (selectedDays.contains('Thursday')) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: closingTime,
                                    openingTime: openingTime,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: closingTime,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            openingTime = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek ==
                                                    'Thursday')
                                                .from = openingTime;
                                          });
                                        }
                                      });
                                    },
                                    onSaved: () {
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    onClosingTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: closingTime,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            closingTime = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek ==
                                                    'Thursday')
                                                .to = closingTime;
                                          });
                                        }
                                      });
                                    },
                                  );
                                });
                              });
                        } else {
                          ToastUtil.showToast(
                            context,
                            'Your availability is off',
                          );
                        }
                      },
                      from: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Thursday')
                          .from!
                          .format(context),
                      to: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Thursday')
                          .to!
                          .format(context),
                      isActive: selectedDays.contains('Thursday'),
                      onChanged: (v) => toggleSelection('Thursday'),
                      paddingRed: 10,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Friday',
                      isActive: selectedDays.contains('Friday'),
                      onHourSelected: () {
                        if (selectedDays.contains('Friday')) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: friClosing,
                                    openingTime: friOpening,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: friOpening,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            friOpening = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek == 'Friday')
                                                .from = friOpening;
                                          });
                                        }
                                      });
                                    },
                                    onSaved: () {
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    onClosingTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: friClosing,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            friClosing = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek == 'Friday')
                                                .to = friClosing;
                                          });
                                        }
                                      });
                                    },
                                  );
                                });
                              });
                        } else {
                          ToastUtil.showToast(
                            context,
                            'Your availability is off',
                          );
                        }
                      },
                      onChanged: (v) => toggleSelection('Friday'),
                      from: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Friday')
                          .from!
                          .format(context),
                      to: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Friday')
                          .to!
                          .format(context),
                      paddingRed: -14,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Saturday',
                      onHourSelected: () {
                        if (selectedDays.contains('Saturday')) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: satClosing,
                                    openingTime: satOpening,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: satOpening,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            satOpening = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek ==
                                                    'Saturday')
                                                .from = satOpening;
                                          });
                                        }
                                      });
                                    },
                                    onSaved: () {
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    onClosingTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: satClosing,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            satClosing = value;
                                            availability
                                                .firstWhere((e) =>
                                                    e.dayOfTheWeek ==
                                                    'Saturday')
                                                .to = satClosing;
                                          });
                                        }
                                      });
                                    },
                                  );
                                });
                              });
                        } else {
                          ToastUtil.showToast(
                            context,
                            'Your availability is off',
                          );
                        }
                      },
                      isActive: selectedDays.contains('Saturday'),
                      onChanged: (v) => toggleSelection('Saturday'),
                      from: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Saturday')
                          .from!
                          .format(context),
                      to: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Saturday')
                          .to!
                          .format(context),
                      paddingRed: 9,
                    ),
                    const Divider(
                      height: 8,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 25.0,
                    bottom: 16.0,
                  ),
                  child: PrimaryButton(
                    label: model.isBusy ? 'Please wait...' : 'Done',
                    onPressed: () async {
                      BusinessSetupRequestBody body = BusinessSetupRequestBody(
                        businessName: widget.payload.businessName,
                        phoneNumber: widget.payload.phoneNumber,
                        serviceCategoryIds: widget.payload.serviceCategoryIds,
                        website: widget.payload.website,
                        address: widget.payload.address?['place'],
                        availability: availability,
                      );
                      ApiResponse res = await model.createBusiness(body);
                      if (res.isSuccess == true) {
                        Navigator.pushNamed(
                          context,
                          RouteNames.homePage,
                        );
                      } else {
                        return ToastUtil.showToast(
                          context,
                          res.message.toString(),
                        );
                      }
                    },
                  ),
                )
              ],
            );
          })),
        ),
      ),
    );
  }
}

class TimeSelectionWidget extends StatelessWidget {
  TimeSelectionWidget({
    super.key,
    required this.closingTime,
    this.onOpeningTimeSelected,
    required this.openingTime,
    this.onClosingTimeSelected,
    this.onSaved,
  });
  final TimeOfDay closingTime;
  final TimeOfDay openingTime;
  final Function()? onOpeningTimeSelected;
  final Function()? onSaved;
  final Function()? onClosingTimeSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: onOpeningTimeSelected,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Opening time', style: GlobalStyles.pSize16),
                      const SizedBox(
                        height: 8.0,
                      ),
                      Container(
                        height: 56,
                        padding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 24,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFD9D9D9),
                          ),
                          borderRadius: BorderRadius.circular(
                            40,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(openingTime.format(context).toString()),
                            Expanded(child: SizedBox()),
                            Icon(
                              Icons.arrow_drop_down,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              Expanded(
                child: InkWell(
                  onTap: onClosingTimeSelected,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('End time', style: GlobalStyles.pSize16),
                      const SizedBox(
                        height: 8.0,
                      ),
                      Container(
                        height: 56,
                        padding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 24,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFD9D9D9),
                          ),
                          borderRadius: BorderRadius.circular(
                            40,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(closingTime.format(context).toString()),
                            Expanded(child: SizedBox()),
                            Icon(
                              Icons.arrow_drop_down,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 300,
          ),
          PrimaryButton(onPressed: onSaved, label: 'Save')
        ],
      ),
    );
  }
}

class BusinessHoursCard extends StatelessWidget {
  const BusinessHoursCard(
      {super.key,
      required this.dayOfTheWeek,
      this.paddingRed,
      this.from,
      this.to,
      this.isActive = true,
      this.onHourSelected,
      this.onChanged});
  final String dayOfTheWeek;
  final String? from;
  final String? to;
  final Function()? onHourSelected;
  final double? paddingRed;
  final bool isActive;
  final Function(bool v)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Switch(
          activeTrackColor: const Color(0xFF289B34),
          inactiveThumbColor: Colors.white,
          trackOutlineColor:
              MaterialStateProperty.all<Color>(const Color(0xFFD9D9D9)),
          inactiveTrackColor: const Color(0xFFD9D9D9),
          value: isActive,
          onChanged: onChanged,
        ),
        Padding(
          padding: EdgeInsets.only(left: 12.0, right: 61.0 - (paddingRed ?? 0)),
          child: Text(
            dayOfTheWeek,
            style: GlobalStyles.pSize16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        InkWell(
          onTap: onHourSelected,
          child: Text(
            isActive ? '$from - $to' : 'Closed',
            style: GlobalStyles.pSize16.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        const Expanded(
          child: SizedBox(),
        ),
        if (dayOfTheWeek != 'Sunday' || dayOfTheWeek != 'Saturday')
          InkWell(
            onTap: onHourSelected,
            child: SvgPicture.asset(
              'assets/icons/arrow-right.svg',
              height: 12,
              width: 12,
            ),
          ),
      ],
    );
  }
}
