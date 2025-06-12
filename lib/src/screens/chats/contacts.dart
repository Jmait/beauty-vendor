import 'package:beauty_connect_vendor/constants/routes_names.dart';
import 'package:beauty_connect_vendor/constants/styles.dart';
import 'package:beauty_connect_vendor/constants/svg_icons.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_vendor/core/viewModels/chat_vm/chat_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_vendor/src/screens/notifications/activity/appointment.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ChatContactPage extends StatelessWidget {
  const ChatContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppCustomHeader(
                  title: 'Chats',
                ),
                const SizedBox(
                  height: 60,
                ),
                BaseViewModel<ChatViewModel>(onModelReady: (model) {
                  model.getChats();
                  model.initializedSocket('$globalBusinessId');
                }, builder: (context, model, child) {
                  if (model.isBusy) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (model.contactList!.isEmpty) {
                    return const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 80,
                        ),
                        ChatContactsEmptyStateCard(),
                      ],
                    );
                  }

                  return Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height,
                        child: ListView.builder(
                            itemCount: model.contactList?.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    RouteNames.chatPage,
                                    arguments: ChatPageNavigationData(
                                      receiverId:
                                          model.contactList?[index].user2?.id,
                                      senderId: globalBusinessId,
                                      receiverName:
                                          '${model.contactList?[index].user2?.lastName} ${model.contactList?[index].user2?.firstName}',
                                    ),
                                  );
                                },
                                child: ContactsCard(
                                  image: model.contactList?[index].user2?.image,
                                  firstName: model
                                      .contactList?[index].user2?.firstName,
                                  lastName:
                                      model.contactList?[index].user2?.lastName,
                                  name:
                                      '${model.contactList?[index].user2?.lastName} ${model.contactList?[index].user2?.firstName}',
                                  message: model.contactList?[index].message,
                                ),
                              );
                            }),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ChatContactsEmptyStateCard extends StatelessWidget {
  const ChatContactsEmptyStateCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SvgPicture.asset(
            SvgIcons.noMessageEmoji,
          ),
        ),
        Text(
          'No Chat Yet',
          style: GlobalStyles.pSize20.copyWith(
            fontSize: 21,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        SizedBox(
          width: 350,
          height: 48,
          child: Text(
            'Your messages will appear here',
            style: GlobalStyles.pSize16.copyWith(
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class ContactsCard extends StatelessWidget {
  const ContactsCard({
    super.key,
    this.message,
    this.name,
    this.firstName,
    this.lastName,
    this.image,
  });
  final String? message;
  final String? name;
  final String? image;
  final String? firstName;
  final String? lastName;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              LoggedInUserImagePlaceholder(
                imageUrl: image,
                placeHolder: '${firstName![0]}${lastName![0]}',
              ),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: Text(
                  '$name',
                  style: GlobalStyles.pSize16.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: SizedBox(
                  width: 170,
                  child: Text(
                    '$message',
                    overflow: TextOverflow.ellipsis,
                    style: GlobalStyles.pSize16,
                  ),
                ),
              )
            ],
          ),
          const Divider(
            thickness: 0.5,
            color: Color(0xFFD5D7D5),
          ),
        ],
      ),
    );
  }
}
