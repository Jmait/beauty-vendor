import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SecondProductIntroductionPage extends StatelessWidget {
  const SecondProductIntroductionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 48.0, right: 60, left: 61),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 112, right: 112),
              child: Row(children: [
                Expanded(
                  child: SizedBox(
                    height: 17.22,
                    width: 17.22,
                    child: CircleAvatar(),
                  ),
                ),
                SizedBox(
                  width: 14,
                ),
                Expanded(
                  child: SizedBox(
                    height: 17.22,
                    width: 17.22,
                    child: CircleAvatar(
                      backgroundColor: Color(0xFF031624),
                    ),
                  ),
                ),
                SizedBox(
                  width: 14,
                ),
                Expanded(
                  child: SizedBox(
                    height: 17.22,
                    width: 17.22,
                    child: CircleAvatar(),
                  ),
                ),
              ]),
            ),
            SizedBox(
              height: 94,
            ),
            Center(
              child: Stack(
                children: [
                  Column(
                    children: [
                      SizedBox(
                        height: 253.57,
                        width: 253.57,
                        child: Card(
                          elevation: 15.65,
                          shadowColor: Colors.grey,
                          surfaceTintColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(31.3),
                          ),
                          child: Padding(
                            padding:
                                const EdgeInsets.only(left: 19.0, right: 18),
                            child: Column(
                              children: [
                                const SizedBox(
                                  height: 12.0,
                                ),
                                SizedBox(
                                  height: 12,
                                  width: 108,
                                  child: Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    color: const Color(0xFbD9D9D9),
                                  ),
                                ),
                                const SizedBox(
                                  height: 31,
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: 23.0,
                                  ),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                          height: 24.0,
                                          width: 24.0,
                                          child: CircleAvatar(
                                            backgroundColor: Color(0xFF1F42BC),
                                          )),
                                      SizedBox(
                                        width: 9.78,
                                      ),
                                      SizedBox(
                                          width: 43,
                                          height: 29,
                                          child: Text(
                                            '****',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(fontSize: 21.0),
                                          )),
                                      SizedBox(
                                        width: 43,
                                        height: 28,
                                        child: Text(
                                          '1234',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 21,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 18.0,
                                      ),
                                      Stack(
                                        children: [
                                          SizedBox(
                                            height: 20,
                                            width: 19.17,
                                            child: CircleAvatar(
                                              backgroundColor: Colors.red,
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(left: 8.0),
                                            child: SizedBox(
                                              height: 20,
                                              width: 19,
                                              child: CircleAvatar(
                                                backgroundColor:
                                                    Color(0xFFF2AD45),
                                              ),
                                            ),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 77.0,
                                ),
                                SizedBox(
                                  height: 56,
                                  width: 216,
                                  child: Card(
                                    color: const Color(0xFbD9D9D9),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 54,
                      ),
                      const Column(
                        children: [
                          SizedBox(
                            width: 272,
                            height: 29,
                            child: Text(
                              'The easiest way to get paid',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 16,
                          ),
                          SizedBox(
                            width: 295,
                            height: 42,
                            child: Text(
                              'Easy appointment managemnt tools and calendar with notifications',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(
                    width: 307,
                    height: 272,
                    child: Stack(
                      children: [
                        Padding(
                          padding:
                              const EdgeInsets.only(top: 100.0, bottom: 71.57),
                          child: Align(
                            alignment: AlignmentDirectional.topStart,
                            child: SizedBox(
                              height: 82,
                              width: 82,
                              child: Container(
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: SvgPicture.asset(
                                    'assets/icons/wallet-3.svg',
                                    height: 10,
                                    width: 10,
                                  ),
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.red,
                                  ),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(50),
                                  ),
                                  color: GlobalStyles.lightPrimaryColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 215.0, bottom: 18.43),
                          child: Align(
                            alignment: AlignmentDirectional.bottomCenter,
                            child: SizedBox(
                              height: 55,
                              width: 55,
                              child: Container(
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: SvgPicture.asset(
                                    'assets/icons/card.svg',
                                    height: 10,
                                    width: 10,
                                  ),
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.red,
                                  ),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(50),
                                  ),
                                  color: GlobalStyles.lightPrimaryColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 60,
            ),
            PrimaryButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    RouteNames.onboardingPage3,
                  );
                },
                label: 'Next'),
          ],
        ),
      ),
    ));
  }
}
