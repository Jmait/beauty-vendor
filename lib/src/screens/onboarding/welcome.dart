import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/src/screens/onboarding/first_intro.dart';
import 'package:beauty_connect_vendor/src/screens/onboarding/onboarding.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';



// Mock GlobalStyles class - replace with your actual implementation
class GlobalStyles {
  static const Color lightPrimaryColor = Color(0xFFE3F2FD);
}

// Mock PrimaryButton widget - replace with your actual implementation

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController _pageController = PageController();
  int _currentPage = 0;
  final int _totalPages = 3;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _finishOnboarding() {
  
                 Navigator.pushNamed(
                    context,
                    RouteNames.signupStepOne,
                  );  
  
    
  }

  Widget _buildProgressIndicator() {
    return Padding(
      padding: const EdgeInsets.only(left: 112, right: 112, top: 60),
      child: Row(
        children: List.generate(_totalPages, (index) {
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(right: index < _totalPages - 1 ? 14 : 0),
              child: SizedBox(
                height: 17.22,
                width: 17.22,
                child: CircleAvatar(
                  backgroundColor: _currentPage == index 
                      ? Color(0xFF031624) 
                      : Colors.grey[300],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            _buildProgressIndicator(),
            
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                children: [
                  FirstProductIntroductionPage(),
                  SecondProductIntroductionPage(),
                  ThirdProductIntroductionPage(),
                ],
              ),
            ),
            
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: PrimaryButton(
                label:_currentPage == _totalPages - 1 ? 'Get Started' : 'Next',
                onPressed:_nextPage
                            ),
              ),
         
          ],
        ),
      ),
    );
  }

  Widget _buildFirstPage() {
    return Center(
      child: Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: 253,
                width: 253,
                child: Card(
                  elevation: 15.65,
                  shadowColor: Colors.grey,
                  surfaceTintColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(31.3),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 19.0, right: 18),
                    child: Column(
                      children: [
                        const SizedBox(height: 12.0),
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
                        const SizedBox(height: 38.0),
                        SizedBox(
                          height: 40,
                          width: 216,
                          child: Card(
                            color: const Color(0xFbD9D9D9),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15.0),
                        SizedBox(
                          height: 40,
                          width: 216,
                          child: Card(
                            color: const Color(0xFbD9D9D9),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15.0),
                        SizedBox(
                          height: 40,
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
              const SizedBox(height: 54),
              Column(
                children: [
                  SizedBox(
                    width: 272,
                    height: 58,
                    child: Text(
                      'Tools to boost your business',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: 295,
                    height: 42,
                    child: Text(
                      'Easy appointment managemnt tools and calendar with notifications',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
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
                  padding: const EdgeInsets.only(top: 32.0),
                  child: Align(
                    alignment: AlignmentDirectional.topStart,
                    child: Container(
                      height: 56,
                      width: 56,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.red),
                        borderRadius: BorderRadius.all(Radius.circular(50)),
                        color: GlobalStyles.lightPrimaryColor,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Icon(Icons.note, size: 24, color: Colors.blue),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 109.57, top: 74),
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: SizedBox(
                      height: 70,
                      width: 70,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.red),
                          borderRadius: BorderRadius.all(Radius.circular(50)),
                          color: GlobalStyles.lightPrimaryColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Icon(Icons.calendar_today, size: 24, color: Colors.blue),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 127.22, right: 18.43),
                  child: Align(
                    alignment: AlignmentDirectional.bottomCenter,
                    child: SizedBox(
                      height: 82,
                      width: 82,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.red),
                          borderRadius: BorderRadius.all(Radius.circular(50)),
                          color: GlobalStyles.lightPrimaryColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Icon(Icons.volume_up, size: 24, color: Colors.blue),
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
    );
  }

  Widget _buildSecondPage() {
    return Center(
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
                    padding: const EdgeInsets.only(left: 19.0, right: 18),
                    child: Column(
                      children: [
                        const SizedBox(height: 12.0),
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
                        const SizedBox(height: 31),
                        Padding(
                          padding: EdgeInsets.only(left: 23.0),
                          child: Row(
                            children: [
                              SizedBox(
                                height: 24.0,
                                width: 24.0,
                                child: CircleAvatar(
                                  backgroundColor: Color(0xFF1F42BC),
                                ),
                              ),
                              SizedBox(width: 9.78),
                              SizedBox(
                                width: 43,
                                height: 29,
                                child: Text(
                                  '****',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 21.0),
                                ),
                              ),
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
                              SizedBox(width: 18.0),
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
                                        backgroundColor: Color(0xFFF2AD45),
                                      ),
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        const SizedBox(height: 77.0),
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
              const SizedBox(height: 54),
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
                  SizedBox(height: 16),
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
                  padding: const EdgeInsets.only(top: 100.0, bottom: 71.57),
                  child: Align(
                    alignment: AlignmentDirectional.topStart,
                    child: SizedBox(
                      height: 82,
                      width: 82,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.red),
                          borderRadius: const BorderRadius.all(Radius.circular(50)),
                          color: GlobalStyles.lightPrimaryColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Icon(Icons.wallet, size: 24, color: Colors.blue),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 215.0, bottom: 18.43),
                  child: Align(
                    alignment: AlignmentDirectional.bottomCenter,
                    child: SizedBox(
                      height: 55,
                      width: 55,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.red),
                          borderRadius: const BorderRadius.all(Radius.circular(50)),
                          color: GlobalStyles.lightPrimaryColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Icon(Icons.credit_card, size: 24, color: Colors.blue),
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
    );
  }

  Widget _buildThirdPage() {
    return Center(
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
                      SizedBox(height: 31.3),
                    ]),
                  ),
                ),
              ),
              const SizedBox(height: 54),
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
                  SizedBox(height: 16),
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
                      SizedBox(width: 37.57),
                      SizedBox(
                        height: 17.22,
                        width: 17.22,
                        child: CircleAvatar(),
                      ),
                      SizedBox(width: 37.57),
                      SizedBox(
                        height: 17.22,
                        width: 17.22,
                        child: CircleAvatar(),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 51.48, left: 28),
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
                            SizedBox(height: 53.57),
                            Text(
                              '12pm',
                              style: TextStyle(fontSize: 12.52),
                            ),
                            SizedBox(height: 15.78),
                            Text(
                              '1pm',
                              style: TextStyle(fontSize: 12.52),
                            ),
                            SizedBox(height: 15.78),
                            Text(
                              '2pm',
                              style: TextStyle(fontSize: 12.52),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(bottom: 19),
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
                          SizedBox(height: 18.39),
                          Divider(),
                          SizedBox(height: 18.39),
                          Divider(),
                          SizedBox(height: 18.39),
                          Divider(),
                          SizedBox(height: 18.39),
                          Divider(),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 67.3, right: 157.91),
                  child: Align(
                    alignment: AlignmentDirectional.topCenter,
                    child: Container(
                      height: 57.91,
                      width: 160.43,
                      padding: const EdgeInsets.only(
                          top: 9.39, left: 12.52, right: 12.52),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF06D6A0)),
                        borderRadius: const BorderRadius.all(Radius.circular(10.96)),
                        color: const Color(0xFFE9FFF9),
                      ),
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
                          SizedBox(height: 6.26),
                          Text(
                            'Haircut',
                            style: TextStyle(fontSize: 12.52),
                          )
                        ],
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
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFFFD166)),
                        borderRadius: const BorderRadius.all(Radius.circular(10.96)),
                        color: const Color(0xFFFCF3DE),
                      ),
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
                          SizedBox(height: 6.26),
                          Text(
                            'Manicure',
                            style: TextStyle(fontSize: 12.52),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}