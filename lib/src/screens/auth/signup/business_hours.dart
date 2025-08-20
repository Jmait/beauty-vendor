import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/services_vm/service_api_vm.dart';

import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:beauty_connect_vendor/src/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

TimeOfDay fixedTime(int hour, [int minute = 0]) {
  return TimeOfDay(hour: hour, minute: minute);
}
class BusinessHoursPage extends StatefulWidget {
  const BusinessHoursPage({super.key, required this.payload});
  final BusinessSetupRequestBody payload;
  @override
  State<BusinessHoursPage> createState() => _SignupPageStepFourState();
}

class _SignupPageStepFourState extends State<BusinessHoursPage> {



   

   final availability = <BusinessAvailability>[
  BusinessAvailability('Monday', fixedTime(8), fixedTime(16), true),
  BusinessAvailability('Tuesday', fixedTime(8), fixedTime(16), true),
  BusinessAvailability('Wednesday', fixedTime(8), fixedTime(16), true),
  BusinessAvailability('Thursday', fixedTime(8), fixedTime(16), true),
  BusinessAvailability('Friday', fixedTime(8), fixedTime(16), true),
  BusinessAvailability('Saturday', fixedTime(10), fixedTime(14), false),
  BusinessAvailability('Sunday', fixedTime(10), fixedTime(14), false),
];
BusinessAvailability selectAvailability(String dayOfTheWeek){
   return availability.firstWhere((e)=>e.dayOfTheWeek==dayOfTheWeek);
   }

    void toggleSelection(String dayOfTheWeek) {
     final day = selectAvailability(dayOfTheWeek);
    setState(() {
      if (day.isOn==true) {
          
          day.isOn = false;
          
      } else {
       day.isOn=true;
        
      }
    });
  }
 

   TimeOfDay setOpeningTime(String dayOfTheWeek, TimeOfDay time){

   return availability.firstWhere((e)=>e.dayOfTheWeek==dayOfTheWeek).from=time;
   }
  TimeOfDay setClosingTime(String dayOfTheWeek, TimeOfDay time) {
  final dayAvailability = availability.firstWhere(
    (e) => e.dayOfTheWeek == dayOfTheWeek,
    orElse: () => throw Exception('Day not found'),
  );

  final openingMinutes = dayAvailability.from.hour * 60 + dayAvailability.from.minute;
  final closingMinutes = time.hour * 60 + time.minute;

  if (closingMinutes <= openingMinutes) {
    ToastUtil.showToast(context, 'Select time greater than your opening time');
    return dayAvailability.to;
  }

  dayAvailability.to = time;
  return dayAvailability.to;
}

 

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
                      isActive: selectAvailability('Sunday').isOn==true,
                      onChanged: (v) => toggleSelection('Sunday'),
                      onHourSelected: () {
                        if (selectAvailability('Sunday').isOn==true) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: selectAvailability('Sunday').to,
                                    openingTime: selectAvailability('Sunday').from,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: selectAvailability('Sunday').from,
                                      ).then((value) {
                                        if (value != null) {

                                          setModalState(() {
                                             setOpeningTime('Sunday', value);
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
                                        initialTime: selectAvailability('Sunday').to,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                           setClosingTime('Sunday', value);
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
                          .from
                          .format(context),
                      to: availability
                          .firstWhere((e) => e.dayOfTheWeek == 'Sunday')
                          .to
                          .format(context),
                      paddingRed: -3,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Monday',
                      isActive:  selectAvailability('Monday').isOn==true,
                      onChanged: (v) => toggleSelection('Monday'),
                      onHourSelected: () {
                        if ( selectAvailability('Monday').isOn==true) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: selectAvailability('Monday').to,
                                    openingTime: selectAvailability('Monday').from,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: selectAvailability('Monday').from,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            setOpeningTime('Monday', value);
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
                                        initialTime: selectAvailability('Monday').to,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                           setClosingTime('Monday', value);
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
                      from:selectAvailability('Monday').from
                          .format(context),
                      to: selectAvailability('Monday').to
                          .format(context),
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Tuesday',
                      isActive: selectAvailability('Tuesday').isOn==true,
                      onChanged: (v) => toggleSelection('Tuesday'),
                      onHourSelected: () {
                        if ( selectAvailability('Tuesday').isOn==true) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: selectAvailability('Tuesday').to,
                                    openingTime: selectAvailability('Tuesday').from,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: selectAvailability('Tuesday').from,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            setOpeningTime('Tuesday', value);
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
                                        initialTime: selectAvailability('Tuesday').to,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                              setClosingTime('Tuesday', value);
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
                      from:selectAvailability('Tuesday').from
                          .format(context),
                      to: selectAvailability('Tuesday').to
                          .format(context),
                      paddingRed: 4,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Wednesday',
                      isActive: selectAvailability('Wednesday').isOn==true,
                      onChanged: (v) => toggleSelection('Wednesday'),
                      onHourSelected: () {
                        if (selectAvailability('Wednesday').isOn==true) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: selectAvailability('Wednesday').to,
                                    openingTime: selectAvailability('Wednesday').from,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: selectAvailability('Wednesday').from,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                           setOpeningTime('Wednesday', value);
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
                                        initialTime: selectAvailability('Wednesday').to,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            setClosingTime('Wednesday', value);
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
                      from: selectAvailability('Wednesday').from
                          .format(context),
                      to: selectAvailability('Wednesday').to
                          .format(context),
                      paddingRed: 28,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Thursday',
                      onHourSelected: () {
                        if (selectAvailability('Thursday').isOn==true) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: selectAvailability('Thursday').to,
                                    openingTime: selectAvailability('Thursday').from,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: selectAvailability('Thursday').to,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            setOpeningTime('Thursday', value);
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
                                        initialTime: selectAvailability('Thursday').to,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {

                                              setClosingTime('Thursday', value);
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
                      from:selectAvailability('Thursday').from
                          .format(context),
                      to: selectAvailability('Thursday').to
                          .format(context),
                      isActive: selectAvailability('Thursday').isOn==true,
                      onChanged: (v) => toggleSelection('Thursday'),
                      paddingRed: 10,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Friday',
                      isActive: selectAvailability('Friday').isOn==true,
                      onHourSelected: () {
                        if ( selectAvailability('Friday').isOn==true) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: selectAvailability('Friday').to,
                                    openingTime: selectAvailability('Friday').from,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: selectAvailability('Friday').from,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            setOpeningTime('Friday', value);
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
                                        initialTime:  selectAvailability('Friday').to,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                            
                                             setClosingTime('Friday', value);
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
                      from: selectAvailability('Friday').from
                          .format(context),
                      to: selectAvailability('Friday').to
                          .format(context),
                      paddingRed: -14,
                    ),
                    const Divider(
                      height: 8,
                    ),
                    BusinessHoursCard(
                      dayOfTheWeek: 'Saturday',
                      onHourSelected: () {
                        if ( selectAvailability('Saturday').isOn==true) {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              enableDrag: false,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (context, setModalState) {
                                  return TimeSelectionWidget(
                                    closingTime: selectAvailability('Saturday').to,
                                    openingTime: selectAvailability('Saturday').from,
                                    onOpeningTimeSelected: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: selectAvailability('Saturday').from,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                              try{
                                                setClosingTime('Saturday', value);
                                              }catch(error){
                                                ToastUtil.showToast(context, error.toString());
                                              }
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
                                        initialTime: selectAvailability('Saturday').to,
                                      ).then((value) {
                                        if (value != null) {
                                          setModalState(() {
                                             setClosingTime('Saturday', value);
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
                      isActive: selectAvailability('Saturday').isOn==true,
                      onChanged: (v) => toggleSelection('Saturday'),
                      from:selectAvailability('Saturday').from
                          .format(context),
                      to: selectAvailability('Saturday').to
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
                      print(widget.payload.address);
                      BusinessSetupRequestBody body = BusinessSetupRequestBody(
                        businessName: widget.payload.businessName,
                        phoneNumber: widget.payload.phoneNumber,
                        serviceCategoryIds: widget.payload.serviceCategoryIds,
                        website: widget.payload.website,
                        address: widget.payload.address,
                        availability: availability,
                      );
                      print(body.toJson());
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
