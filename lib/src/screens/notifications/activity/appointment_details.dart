import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/services_vm/booking_page_vm.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:beauty_connect_vendor/src/widgets/cards.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppointmentDetails extends StatelessWidget {
  const AppointmentDetails({super.key, required this.bookingDetails});
  final BookedAppointMentDetails bookingDetails;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                '8: 00 AM, Sat 30',
                style: GlobalStyles.pSize16,
              ),
            ),
          ],
        ),
        body: BaseViewModel<BookingViewModel>(builder: (context, model, child) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CachedNetworkImage(
                  imageUrl: '${bookingDetails.businessImage}',
                  width: double.infinity,
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      const Center(child: Icon(Icons.error)),
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    '${bookingDetails.businessName}',
                    style: GlobalStyles.pSize20.copyWith(
                      fontSize: 25.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${bookingDetails.address}',
                        style: GlobalStyles.pSize16.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(
                        width: 28.0,
                      ),
                      Text(
                        'Get Directions',
                        style: GlobalStyles.pSize16
                            .copyWith(color: Color(0xFFE77817)),
                      ),
                      const SizedBox(
                        width: 4.0,
                      ),
                      // InkWell(
                      //   onTap: () {
                      //     // model.getBusinessDirection(
                      //     //   num.parse('${bookingDetails.lat}'),
                      //     //   num.parse('${bookingDetails.lng}'),
                      //     // );
                      //   },
                      //   child: SvgPicture.asset(
                      //     SvgIcons.routeSquare,
                      //   ),
                      // )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 56,
                ),
                if (bookingDetails.status == 'FINISHED')
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: PrimaryButton(onPressed: () {}, label: 'Book again'),
                  ),
                if (bookingDetails.status == 'PENDING')
                  Padding(
                      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                      child: Column(children: [
                        SecondaryButton(
                          label: 'Reschedule',
                          onPressed: () {},
                        ),
                        const SizedBox(
                          height: 16.0,
                        ),
                        SecondaryButton(
                            label: 'Cancel',
                            borderColor: const Color(0xFFA10909),
                            textColor: const Color(0xFFA10909),
                            onPressed: () {
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return Dialog(
                                      child: CustomAlertDialog(
                                          content:
                                              'Are you sure you want to cancel? This action cannot be undone',
                                          acceptText: model.isBusy
                                              ? 'Please wait...'
                                              : 'Cancel Booking',
                                          onAccept: () async {
                                            model.cancelBooking(bookingDetails
                                                .bookingId
                                                .toString());
                                          }),
                                    );
                                  });
                            })
                      ]))
              ],
            ),
          );
        }),
      ),
    );
  }
}

class BookedAppointMentDetails {
  String? bookingId;
  String? businessImage;
  String? businessName;
  String? address;
  String? status;
  String? serviceName;
  String? price;
  String? date;
  double? lat;
  double? lng;
  BookedAppointMentDetails({
    this.bookingId,
    this.businessImage,
    this.businessName,
    this.status,
    this.address,
    this.serviceName,
    this.price,
    this.lat,
    this.lng,
    this.date,
  });
}
//  Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Container(
//                     width: 342.91,
//                     height: 52.91,
//                     padding: const EdgeInsets.only(
//                       left: 24.0,
//                       right: 10,
//                       top: 10,
//                       bottom: 24,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8.0),
//                     ),
//                     child: Center(
//                       child: Row(
//                         children: [
//                           Text(
//                             '${bookingDetails.businessName}',
//                             textAlign: TextAlign.center,
//                             style: GlobalStyles.pSize16.copyWith(),
//                           ),
//                           const SizedBox(
//                             width: 82,
//                           ),
                          // InkWell(
                          //   onTap: () {
                          //     model.getBusinessDirection(
                          //         num.parse('${bookingDetails.lat}'),
                          //         num.parse('${bookingDetails.lng}'));
                          //   },
                          //   child: SvgPicture.asset(
                          //     SvgIcons.routeSquare,
                          //   ),
                          // )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),