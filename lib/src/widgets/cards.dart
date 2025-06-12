import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
// import 'package:intl/intl.dart';

class ReviewsCard extends StatelessWidget {
  const ReviewsCard({
    super.key,
    this.fullName,
    this.message,
    this.image,
    this.ratings = 0,
    this.datePosted,
  });
  final String? fullName;
  final String? message;
  final String? image;
  final double ratings;
  final String? datePosted;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 66,
              width: 66,
              child: CircleAvatar(),
            ),
            SizedBox(
              width: 16.0,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$fullName',
                  style: GlobalStyles.pSize16,
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Text(
                  '$datePosted',
                  style: GlobalStyles.pSize16,
                )
              ],
            )
          ],
        ),
        const SizedBox(
          height: 16,
        ),
        RatingBar.builder(
          initialRating: ratings,
          minRating: 1,
          itemSize: 16,
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: 5,
          itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
          itemBuilder: (context, _) => Icon(
            Icons.star,
            color: Colors.amber,
          ),
          onRatingUpdate: (rating) {},
        ),
        const SizedBox(
          height: 16,
        ),
        Expanded(
          child: Text(
            '$message',
            style: GlobalStyles.pSize16.copyWith(
              fontWeight: FontWeight.w400,
              color: const Color(0xFF0B0C0C),
            ),
          ),
        ),
      ],
    );
  }
}

/// A card used in analytics page to  display data///
class AnalyticsCards extends StatelessWidget {
  const AnalyticsCards({
    super.key,
    required this.analyticsTitle,
    required this.analyticsMetrics,
    required this.metricPercentage,
    this.onTap,
    this.isRatingCard = false,
    this.color = const Color(0xFF031624),
    this.textColor = Colors.black,
  });
  final Color color;
  final String analyticsTitle;
  final String analyticsMetrics;
  final String metricPercentage;
  final bool isRatingCard;
  final Color textColor;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 190,
        height: 146,
        padding: const EdgeInsets.only(
          top: 20,
          left: 22,
          bottom: 17.0,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              analyticsTitle,
              style: GlobalStyles.pSize16.copyWith(color: textColor),
            ),
            const SizedBox(
              height: 8.0,
            ),
            Expanded(
              child: Row(
                children: [
                  Text(
                    analyticsMetrics,
                    style: GlobalStyles.pSize20.copyWith(
                      fontSize: 25,
                      color: textColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(
                    width: 6.0,
                  ),
                  isRatingCard
                      ? SvgPicture.asset(SvgIcons.clarityStar)
                      : const SizedBox()
                ],
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Row(
              children: [
                SvgPicture.asset(
                  SvgIcons.greenArrowUp,
                ),
                SizedBox(
                  // width: 30,
                  height: 21,
                  child: Text(
                    '$metricPercentage%',
                    textDirection: TextDirection.ltr,
                    style: GlobalStyles.pSize16.copyWith(
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF289B34),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 4.0,
                ),
                Text(
                  'vs last month',
                  style: GlobalStyles.pSize12.copyWith(color: textColor),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class CustomAlertDialog extends StatelessWidget {
  const CustomAlertDialog({
    super.key,
    this.onAccept,
    this.acceptText,
    this.content,
    this.title,
  });
  final Function()? onAccept;
  final String? acceptText;
  final String? content;
  final String? title;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 283,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.only(
        top: 24,
        left: 16,
        right: 16,
      ),
      width: 371,
      child: Column(
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(
                context,
              );
            },
            child: const Align(
                alignment: AlignmentDirectional.topEnd,
                child: Icon(Icons.close)),
          ),
          Text(
            title ?? 'Are you sure',
            style: GlobalStyles.h25
                .copyWith(fontWeight: FontWeight.w700, fontSize: 24),
          ),
          const SizedBox(
            height: 12,
          ),
          Text(
            content ??
                'Are you sure you want to delete this card. This action cannot be undone',
            style: GlobalStyles.pSize14,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 22,
          ),
          SecondaryButton(
            borderColor: const Color(0xFFBF1818),
            textColor: const Color(0xFFA10909),
            onPressed: onAccept,
            label: '$acceptText',
          ),
          const SizedBox(
            height: 12,
          ),
          SecondaryButton(
              label: 'Cancel',
              onPressed: () {
                Navigator.pop(context);
              })
        ],
      ),
    );
  }
}

///A card that render service rendered by vendor
class ServiceCategoriesCard extends StatelessWidget {
  const ServiceCategoriesCard(
      {super.key,
      required this.serviceTitle,
      this.isSelected = false,
      required this.onSelected});
  final String serviceTitle;
  final bool isSelected;
  final Function()? onSelected;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: GestureDetector(
        onTap: onSelected,
        child: Container(
          height: 116,
          width: 394,
          padding:
              const EdgeInsets.only(top: 22, right: 16, bottom: 22, left: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(
              color: isSelected ? Colors.black : const Color(0xFFABABAB),
            ),
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/image-pick.svg',
                height: 72,
                width: 72,
              ),
              const SizedBox(
                width: 24,
              ),
              Text(
                serviceTitle,
                style: GlobalStyles.pSize16.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
