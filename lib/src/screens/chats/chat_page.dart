import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_vendor/core/viewModels/chat_vm/chat_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key, required this.payload});
  final ChatPageNavigationData? payload;
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          '${widget.payload?.receiverName}',
          style: GlobalStyles.h16.copyWith(
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      body: BaseViewModel<OutgoingAndIncomingMessageVm>(
          onModelReady: (model) async {
        await model.initializedSocket('${widget.payload?.senderId}');
        model.getMessages('$globalBusinessId');
        model.incomingMessage();
      }, builder: (context, model, child) {
        return Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16),
          child: Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height,
                child: ListView.builder(
                    itemCount: model.chats?.length,
                    controller: _scrollController,
                    padding: const EdgeInsets.only(bottom: 80),
                    itemBuilder: (context, i) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 10.0, bottom: 12),
                        child: MessageCard(
                          isMe: model.chats?[i].sender ==
                              widget.payload?.senderId,
                          message: '${model.chats?[i].message}',
                        ),
                      );
                    }),
              ),
              Stack(
                alignment: AlignmentDirectional.bottomStart,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: GlobalStyles.primaryLightGreyColor,
                      borderRadius: BorderRadius.all(
                        Radius.circular(8.0),
                      ),
                    ),
                    constraints: const BoxConstraints(
                      maxWidth: 395,
                    ),
                    child: TextFormField(
                      minLines: 1,
                      maxLines: 5,
                      controller: _controller,
                      style: GlobalStyles.pSize14.copyWith(
                        color: Colors.black,
                      ),
                      decoration: InputDecoration(
                        hintStyle: GlobalStyles.pSize14,
                        hintText: 'Send message...',
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        OutGoingMessageBody body = OutGoingMessageBody(
                          receiverId: widget.payload?.receiverId,
                          senderId: globalBusinessId,
                          messageType: 'TEXT',
                          message: _controller.text,
                        );
                        model.sendMessage(body);
                        _controller.clear();
                        _scrollController.animateTo(
                          _scrollController.position.maxScrollExtent,
                          curve: Curves.easeOut,
                          duration: const Duration(milliseconds: 100),
                        );
                      },
                      child: Align(
                        alignment: AlignmentDirectional.bottomEnd,
                        child: Transform.rotate(
                          angle: 175,
                          child: const Icon(Icons.send),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    ));
  }
}

class MessageCard extends StatelessWidget {
  const MessageCard({super.key, this.isMe = true, required this.message});
  final bool isMe;
  final String message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.topRight : Alignment.topLeft,
      child: Container(
        padding:
            const EdgeInsets.only(top: 5.0, bottom: 5.0, right: 8.0, left: 8.0),
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xFFE2E2E2),
          ),
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(isMe ? 5.0 : 15.0),
              topLeft: Radius.circular(isMe ? 15.0 : 5.0),
              bottomLeft: Radius.circular(isMe ? 5.0 : 15.0),
              bottomRight: Radius.circular(isMe ? 15.0 : 5.0)),
          color: isMe ? const Color(0xFF031624) : Colors.white,
        ),
        constraints: const BoxConstraints(
          minHeight: 41,
          minWidth: 123,
          maxWidth: 254,
        ),
        child: Text(
          message,
          style: GlobalStyles.pSize14.copyWith(
            color: isMe ? Colors.white : Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
