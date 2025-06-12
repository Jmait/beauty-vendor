import 'package:beauty_connect_vendor/core/apis/chat/chat_api.dart';
import 'package:beauty_connect_vendor/core/model/chat/contacts.model.dart';
import 'package:beauty_connect_vendor/core/network/storage.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/app_state.dart';
import 'package:dio/dio.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class OutgoingAndIncomingMessageVm extends BaseModel {
  final ChatAPi _aPi = ChatAPi();
  late io.Socket socket;
  List<ChatData>? _chats = [];
  List<ChatData>? get chats => _chats;
  Future initializedSocket(String userId) async {
    Map<String, dynamic> socketOptions = {
      'transports': ['websocket'],
      'autoConnect': false,
    };
    try {
      socket = io.io(
          'https://beautyconnect-backend.onrender.com?userId=$userId',
          socketOptions);
      socket.io.options?['extraHeaders'] = {
        'Authorization': 'Bearer ${await AccessToken.getToken()}'
      };
      socket.connect();
      socket.onConnect((data) {
        print('i am connected');
        /***Perform desired action */
      });
    } catch (e) {
      // errorMessage = e.toString();
    }
  }

  Future getMessages(user2Id) async {
    try {
      setBusy(true);
      Response response = await _aPi.getMessages(user2Id);
      MessagesExchangeModel model =
          MessagesExchangeModel.fromJson(response.data);
      _chats = model.data?.list;
      setBusy(false);
    } catch (e) {
      setBusy(false);
      print(e);
    }
  }

  void sendMessage(OutGoingMessageBody body) {
    try {
      print(body.toJson());
      socket.emit('sendMessage', body.toJson());
      _chats?.add(
        ChatData(id: '', message: body.message, sender: body.senderId),
      );
      print('sending...');
      notifyListeners();
    } catch (e) {
      print(e);
    }
  }

  void incomingMessage() {
    print('incoming message');
    try {
      socket.on('receivedMessage', (data) {
        IncomingChat chat = IncomingChat.fromJson(data);
        _chats!.add(ChatData(
          message: chat.chat?.message,
          sender: chat.chat?.sender,
        ));
        // print(data);
        notifyListeners();
      });
    } catch (e) {}
  }
}

class ChatViewModel extends BaseModel {
  final ChatAPi _aPi = ChatAPi();
  List<ContactData>? _contactList = [];
  List<ContactData>? get contactList => _contactList;
  late io.Socket socket;
  Future initializedSocket(String userId) async {
    Map<String, dynamic> socketOptions = {
      'transports': ['websocket'],
      'autoConnect': false,
    };
    try {
      socket = io.io(
          'https://beautyconnect-backend.onrender.com?userId=$userId',
          socketOptions);
      socket.io.options?['extraHeaders'] = {
        'Authorization': 'Bearer ${await AccessToken.getToken()}'
      };
      socket.connect();
      socket.onConnect((data) {
        print('i am connected');
        /***Perform desired action */
        socket.emit('sendMessage', {
          'senderId': '$globalBusinessId',
          'receiverId': 'f94fc50a-c9c4-4e6d-a94f-007c125608a4',
          'message': 'hello',
          'senderType': 'BUSINESS',
          'messageType': 'TEXT'
        });
      });
    } catch (e) {
      print(e);
      // errorMessage = e.toString();
    }
  }

  Future getChats() async {
    try {
      setBusy(true);
      Response response = await _aPi.getChats(1, 10);
      ChatContactCardModel model = ChatContactCardModel.fromJson(response.data);

      _contactList = model.data!.list;
      setBusy(false);
    } catch (e) {
      print(e);
      setBusy(false);
    }
  }
}
