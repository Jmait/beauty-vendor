import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/src/widgets/widgets.dart';

import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            bottom: TabBar(
              indicatorColor: const Color(0xFFE77817),
              labelStyle: const TextStyle(
                color: Color(0xFFE77817),
              ),
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              tabs: [
                Text(
                  'Appointments',
                  style: GlobalStyles.pSize16.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  'Reviews',
                  style: GlobalStyles.pSize16.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            title: Padding(
              padding: const EdgeInsets.only(top: 40.0),
              child: Text(
                'Notifications',
                style: GlobalStyles.h25.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          body: TabBarView(
            children: [
              // AppointmentPage(),
              Padding(
                padding: const EdgeInsets.only(top: 40.0, left: 16, right: 16),
                child: ReviewsCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class AppointmentPage extends StatelessWidget {
//   const AppointmentPage({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 40.0, left: 16, right: 16),
//       child: ListView(
//         children: [
//           Container(
//             height: 112,
//             width: 396,
//             padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   height: 80,
//                   width: 80,
//                   child: CircleAvatar(),
//                 ),
//                 SizedBox(
//                   width: 16,
//                 ),
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Full body wax',
//                       overflow: TextOverflow.ellipsis,
//                       style: GlobalStyles.pSize16,
//                     ),
//                     SizedBox(
//                       height: 16,
//                     ),
//                     Text(
//                       '10:00 am Tue 3 Oct for Ayo',
//                       overflow: TextOverflow.ellipsis,
//                       style: GlobalStyles.pSize16.copyWith(
//                         color: Color(0xFF4A4A4A),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16.0),
//               border: Border.all(
//                 color: GlobalStyles.lightGreyColor,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
