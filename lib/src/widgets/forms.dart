import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:flutter/material.dart';

///A short form used to collect code
class CodeVerificationForm extends StatelessWidget {
  const CodeVerificationForm(
      {super.key, this.onChanged, this.controller, this.focusNode});
  final Function(String)? onChanged;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: 87,
      child: TextFormField(
        keyboardType: TextInputType.number,
        onChanged: onChanged,
        controller: controller,
        focusNode: focusNode,
        decoration: InputDecoration(
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide.none,
          ),
          fillColor: GlobalStyles.primaryLightGreyColor,
        ),
      ),
    );
  }
}

class PrimaryFormField extends StatelessWidget {
  const PrimaryFormField(
      {super.key,
      required this.onChanged,
      this.isObscure = false,
      this.readOnly = false,
      this.suffixIcon,
      this.controller,
      this.textInputTyppe,
      this.hintText});
  final Function(String)? onChanged;
  final String? hintText;
  final bool isObscure;
  final bool readOnly;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final TextInputType? textInputTyppe;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: 396,
      child: TextFormField(
        onChanged: onChanged,
        obscureText: isObscure,
        readOnly: readOnly,
        keyboardType: textInputTyppe,
        controller: controller,
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          hintStyle: GlobalStyles.pSize16.copyWith(
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
          hintText: hintText,
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(40),
            ),
            borderSide: BorderSide(
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
