import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/core/viewModels/review_vm/review_vm.dart';

import 'package:beauty_connect_vendor/src/widgets/cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ReviewsPage extends StatelessWidget {
  const ReviewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BaseViewModel<ReviewVm>(onModelReady: (model) async {
            await model.getMyReviews('$globalBusinessId');
          }, builder: (context, model, child) {
            if (model.isBusy)
              return Center(
                child: CircularProgressIndicator(),
              );
            if (model.reviews!.isEmpty) {
              return Column(
                children: [
                  Center(
                    child: SvgPicture.asset(
                      SvgIcons.noRating,
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Text(
                    'You haven’t given any reviews yet',
                    style: GlobalStyles.pSize20,
                  )
                ],
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Reviews',
                  style: GlobalStyles.h25.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                Expanded(
                    child: ListView.builder(
                        itemCount: model.reviews!.length,
                        itemBuilder: (context, index) {
                          DateTime dateTime = DateTime.parse(
                              '${model.reviews?[index].createdAt}');
                          String? formattedDate = DateFormat('d MMM yyyy h:mma')
                              .format(dateTime)
                              .toLowerCase();
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 40.0),
                            child: ReviewsCard(
                              message: model.reviews?[index].message,
                              image: model.reviews?[index].message,
                              datePosted: formattedDate,
                              ratings:
                                  double.parse('${model.reviews?[index].rate}'),
                              fullName:
                                  '${model.reviews![index].appointment?.user?.firstName} ${model.reviews![index].appointment?.user?.lastName}',
                            ),
                          );
                        }))
              ],
            );
          }),
        ),
      ),
    );
  }
}
