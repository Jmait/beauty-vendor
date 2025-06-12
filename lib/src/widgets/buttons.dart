import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
      {super.key,
      required this.onPressed,
      required this.label,
      this.isBusy = false});
  final Function()? onPressed;
  final String? label;
  final bool isBusy;
  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: isBusy ? null : onPressed,
        child: Container(
          width: 396,
          height: 56,
          child: Center(
            child: Text(
              '$label',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(40)),
            gradient: GlobalStyles.primaryLinearGradientColor,
          ),
        ));
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton(
      {super.key,
      required this.label,
      required this.onPressed,
      this.borderColor,
      this.height,
      this.width,
      this.textColor,
      this.iconVisible = false,
      this.assetName});
  final String label;
  final Function()? onPressed;
  final String? assetName;
  final bool iconVisible;
  final Color? borderColor;
  final Color? textColor;
  final double? width;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: width ?? 396,
        height: height ?? 56,
        padding: EdgeInsets.only(top: 12, bottom: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$label',
              style: GlobalStyles.pSize16
                  .copyWith(fontWeight: FontWeight.w500, color: textColor),
            ),
            SizedBox(
              width: 12,
            ),
            if (iconVisible)
              SvgPicture.asset(
                'assets/icons/$assetName',
                height: 24,
                width: 24,
              ),
          ],
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(40),
          ),
          border: Border.all(
            color: borderColor ?? Colors.black,
          ),
        ),
      ),
    );
  }
}
