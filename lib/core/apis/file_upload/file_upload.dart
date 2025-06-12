import 'package:beauty_connect_vendor/core/network/network_request.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http_parser/http_parser.dart';

class FileUploadApi {
  final NetworkProvider _networkProvider = NetworkProvider();
  final FormData formData = FormData();
  Future uploadFile(XFile? filePath) async {
    FormData formData = FormData.fromMap({
      'files': await MultipartFile.fromFile(
        filePath!.path,
        filename: filePath.name,
        contentType: MediaType(
            filePath.mimeType.toString(), filePath.mimeType.toString()),
      ),
    });
    Response response = await _networkProvider
        .call('/file/upload', RequestMethod.post, true, formData: formData);

    return response;
  }
}
