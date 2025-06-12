import 'package:beauty_connect_vendor/core/network/network_request.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:dio/dio.dart';

class ChatAPi {
  final NetworkProvider _networkProvider = NetworkProvider();
  Future getChats(int page, int limit) async {
    Response response = await _networkProvider.call(
      '/chats?page=$page&limit=$limit&userId=$globalBusinessId',
      RequestMethod.get,
      true,
    );
    print(response);
    return response;
  }

  Future getMessages(String businessId) async {
    Response response = await _networkProvider.call(
      '/chat/messages?businessId=$businessId&page=1&limit=10&userId=$globalBusinessId',
      RequestMethod.get,
      true,
    );
    return response;
  }
}
