import 'dart:io';

import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

class UploadWorkPlacePhotoPage extends StatelessWidget {
  const UploadWorkPlacePhotoPage({super.key});

  @override
  Widget build(BuildContext context) {
    XFile? pickedFile;
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                'Workplace Photos',
                style: GlobalStyles.h25.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(
              width: 395,
              height: 48,
              child: Text(
                'Add some workplace photos to give clients a sneak peek of your space before they book your service.',
                style: GlobalStyles.pSize16.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            const SizedBox(
              height: 48.0,
            ),
            BaseViewModel<FileUploadVm>(builder: (context, model, child) {
              return GestureDetector(
                onTap: () async {
                  XFile? file = await ImagePicker().pickImage(
                    source: ImageSource.gallery,
                  );
                  if (file != null) {
                    pickedFile = file;
                    model.setFilePicked(file);
                  }
                },
                child: pickedFile != null
                    ? Image.file(
                        File(model.filePicked!.path),
                      )
                    : SvgPicture.asset(
                        'assets/icons/image-pick-with-border.svg',
                      ),
              );
            }),
            const Expanded(
              child: SizedBox(),
            ),
            
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0, right: 40, left: 40),
              child:
                  BaseViewModel<FileUploadVm>(builder: (context, model, child) {
                return PrimaryButton(
                  onPressed: () async {
                    String? url = await model.uploadFile(pickedFile);
                    if (url != null) {
                      List<String> images = [url];
                      ApiResponse res = await model.updateBusinessImage(
                          images, globalBusinessId);
                      if (res.isSuccess == true && context.mounted) {
                        Navigator.popAndPushNamed(context,RouteNames.homePage,);
                      }
                      //Update the user
                    }
                  },
                  label: model.isBusy ? 'Please wait...' : 'Save',
                );
              }),
            )
          ],
        ),
      ),
    ));
  }
}
