import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';

class ThirdProductIntroductionPage extends StatelessWidget {
  const ThirdProductIntroductionPage({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 48.0, right: 61, left: 60),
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
              ]),
            ),
            SizedBox(height: 94),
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
                          child: const Padding(
                            padding: EdgeInsets.only(left: 19.0, right: 18),
                            child: Column(children: [
                              SizedBox(
                                height: 31.3,
                              ),
                            ]),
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
                            height: 58,
                            child: Text(
                              'Manage your appointments 10x better',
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
                        const Padding(
                          padding: EdgeInsets.only(left: 94.0, top: 31.3),
                          child: Row(
                            children: [
                              SizedBox(
                                height: 17.22,
                                width: 17.22,
                                child: CircleAvatar(),
                              ),
                              SizedBox(
                                width: 37.57,
                              ),
                              SizedBox(
                                height: 17.22,
                                width: 17.22,
                                child: CircleAvatar(),
                              ),
                              SizedBox(
                                width: 37.57,
                              ),
                              SizedBox(
                                height: 17.22,
                                width: 17.22,
                                child: CircleAvatar(),
                              ),
                            ],
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(
                            top: 51.48,
                            left: 28,
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 28.0),
                                child: Column(
                                  children: [
                                    Text(
                                      '10am',
                                      style: TextStyle(fontSize: 12.52),
                                    ),
                                    SizedBox(
                                      height: 53.57,
                                    ),
                                    Text(
                                      '12pm',
                                      style: TextStyle(fontSize: 12.52),
                                    ),
                                    SizedBox(
                                      height: 15.78,
                                    ),
                                    Text(
                                      '1pm',
                                      style: TextStyle(fontSize: 12.52),
                                    ),
                                    SizedBox(
                                      height: 15.78,
                                    ),
                                    Text(
                                      '2pm',
                                      style: TextStyle(fontSize: 12.52),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 19),
                                child: SizedBox(
                                  height: 194.09,
                                  child: VerticalDivider(),
                                ),
                              )
                            ],
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(top: 48.65, left: 46),
                          child: Center(
                            child: SizedBox(
                              width: 194,
                              child: Column(
                                children: [
                                  Divider(),
                                  SizedBox(
                                    height: 18.39,
                                  ),
                                  Divider(),
                                  SizedBox(
                                    height: 18.39,
                                  ),
                                  Divider(),
                                  SizedBox(
                                    height: 18.39,
                                  ),
                                  Divider(),
                                  SizedBox(
                                    height: 18.39,
                                  ),
                                  Divider(),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: 67.3, right: 157.91),
                          child: Align(
                            alignment: AlignmentDirectional.topCenter,
                            child: Container(
                              height: 57.91,
                              width: 160.43,
                              padding: const EdgeInsets.only(
                                  top: 9.39, left: 12.52, right: 12.52),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '1:30am, 18th May',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12.52,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 6.26,
                                  ),
                                  Text(
                                    'Haircut',
                                    style: TextStyle(fontSize: 12.52),
                                  )
                                ],
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xFF06D6A0),
                                ),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(10.96),
                                ),
                                color: const Color(0xFFE9FFF9),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 110, bottom: 43.83, left: 126.78),
                          child: Align(
                            alignment: AlignmentDirectional.center,
                            child: Container(
                              height: 57.91,
                              width: 160.43,
                              padding: const EdgeInsets.only(
                                  top: 9.39, left: 12.52, right: 12.52),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '1:30am, 18th May',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12.52,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 6.26,
                                  ),
                                  Text(
                                    'Manicure',
                                    style: TextStyle(fontSize: 12.52),
                                  )
                                ],
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xFFFFD166),
                                ),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(10.96),
                                ),
                                color: const Color(0xFFFCF3DE),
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
                    RouteNames.signupStepOne,
                  );
                },
                label: 'Next'),
          ],
        ),
      ),
    ));
  }
}
