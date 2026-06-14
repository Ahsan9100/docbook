// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:doc_bookr/controller/Chat_Controller.dart';
import 'package:doc_bookr/model/Doctor/Doctor_Model.dart';
import 'package:doc_bookr/model/Patient/Patient_Model.dart';
import 'package:doc_bookr/screen/doctor/message/message_card.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

import '../../../model/message.dart';

class ChatScreen extends StatefulWidget {
  final String image;
  final String name;
  final String id;
  final String current;
  final String currentimage;
  final String tokken;
  final String currentname;
  final DoctorModel? dmodel;
  final PatientModel? pModel;

  ChatScreen({
    Key? key,
    required this.image,
    required this.name,
    required this.id,
    required this.current,
    required this.currentimage,
    required this.tokken,
    required this.currentname,
    required this.dmodel,
    required this.pModel,
  }) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final FocusNode _textFocusNode = FocusNode();
  @override
  void initState() {
    Get.put(ChatController());
    super.initState();
  }

  var height, width;
  @override
  Widget build(BuildContext context) {
    String chatRoomId(String user1, String user2) {
      if (user1[0].toLowerCase().codeUnits[0] >
          user2.toLowerCase().codeUnits[0]) {
        return "$user1$user2";
      } else {
        return "$user2$user1";
      }
    }

    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context);
        if (_textFocusNode.hasFocus) {
          _textFocusNode.unfocus();
          return false;
        } else if (ChatController.my.showEmoji) {
          ChatController.my.showEmoji = false;
          ChatController.my.update();
        } else if (!_textFocusNode.hasFocus && !ChatController.my.showEmoji) {}

        return false;
      },
      child: GetBuilder<ChatController>(initState: (state) {
        Get.put(ChatController());
        if (_textFocusNode.hasFocus) {
          _textFocusNode.unfocus();
        }
      }, builder: (obj) {
        return Scaffold(
            backgroundColor: const Color(0xffF5F7FA), // Modern light background
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(65),
              child: AppBar(
                elevation: 1,
                shadowColor: Colors.black12,
                backgroundColor: Colors.white,
                leading: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.black87,
                  ),
                ),
                leadingWidth: 40,
                title: Row(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: NetworkImage(widget.image),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            height: 14,
                            width: 14,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.name,
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const Text(
                            "Online",
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                actions: [
                  /*
                  // Audio Call Button
                  ZegoSendCallInvitationButton(
                    isVideoCall: false,
                    invitees: [ZegoUIKitUser(id: widget.id, name: widget.name)],
                    resourceID: "zego_uikit_call",
                    buttonSize: const Size(40, 40),
                    iconSize: const Size(24, 24),
                    icon: ButtonIcon(
                      icon: const Icon(Icons.call, color: Color(0xff0EBE7F), size: 24),
                    ),
                  ),
                  // Video Call Button
                  ZegoSendCallInvitationButton(
                    isVideoCall: true,
                    invitees: [ZegoUIKitUser(id: widget.id, name: widget.name)],
                    resourceID: "zego_uikit_call",
                    buttonSize: const Size(40, 40),
                    iconSize: const Size(24, 24),
                    icon: ButtonIcon(
                      icon: const Icon(Icons.videocam, color: Color(0xff0EBE7F), size: 24),
                    ),
                  ),
                  */
                  const SizedBox(width: 8),
                ],
              ),
            ),
            body: SizedBox(
              height: height,
              width: width,
              child: Column(children: [
                Expanded(
                  child: SizedBox(
                    height: height,
                    width: width,
                    child: StreamBuilder(
                      stream: obj.getAllMessages(
                          chatRoomId(widget.id, widget.current)),
                      builder: (context, snapshot) {
                        switch (snapshot.connectionState) {
                          case ConnectionState.waiting:
                          case ConnectionState.none:
                            return const SizedBox();
                          case ConnectionState.active:
                          case ConnectionState.done:
                            final data = snapshot.data?.docs;
                            obj.list = data
                                    ?.map((e) => Message.fromJson(e.data()))
                                    .toList() ??
                                [];

                            print("obj.list.length ${obj.list.length}");
                            if (obj.list.isNotEmpty) {
                              return ListView.builder(
                                  reverse: true,
                                  itemCount: obj.list.length,
                                  padding: EdgeInsets.symmetric(horizontal: width * 0.02, vertical: height * .02),
                                  physics: const BouncingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return MessageCard(
                                      message: obj.list[index],
                                      current: widget.current,
                                      chatID:
                                          chatRoomId(widget.id, widget.current),
                                    );
                                  });
                            } else {
                              return Center(
                                child: Text("Say Hello! 👋",
                                    style: TextStyle(
                                        fontSize: width * 0.04,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.grey.shade500)),
                              );
                            }
                        }
                      },
                    ),
                  ),
                ),
                _chatInput(obj),
                if (obj.showEmoji)
                  SizedBox(
                    height: height * .35,
                    child: EmojiPicker(
                      textEditingController: obj.textController,
                      config: const Config(
                        bgColor: Color.fromARGB(255, 234, 248, 255),
                        columns: 8,
                        emojiSizeMax: 32 * (1.0),
                      ),
                    ),
                  ),
              ]),
            ));
      }),
    );
  }

  Widget _chatInput(ChatController obj) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: height * 0.015,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xffF5F7FA),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2.0),
                      child: IconButton(
                        onPressed: () {
                          FocusScope.of(context).unfocus();
                          obj.showEmoji = !obj.showEmoji;
                        },
                        icon: const Icon(Icons.emoji_emotions_outlined,
                            color: Colors.grey, size: 24),
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        focusNode: _textFocusNode,
                        controller: obj.textController,
                        keyboardType: TextInputType.multiline,
                        maxLines: 5,
                        minLines: 1,
                        onTap: () {
                          if (obj.showEmoji) {
                            obj.showEmoji = !obj.showEmoji;
                            obj.update();
                          }
                        },
                        onSubmitted: (value) {
                          obj.textController.text.trim();
                          if (obj.textController.text.isNotEmpty) {
                            obj.sendMessage(
                                widget.id,
                                obj.textController.text,
                                widget.current,
                                widget.currentimage,
                                widget.tokken,
                                widget.currentname);
                            obj.textController.text = '';
                          }
                        },
                        decoration: InputDecoration(
                          hintText: "Type a message...",
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: width * 0.035,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    SizedBox(width: width * .02),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Padding(
              padding: const EdgeInsets.only(bottom: 2.0),
              child: Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xff0EBE7F), Color(0xff077A55)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff0EBE7F).withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(23),
                    onTap: () {
                      obj.textController.text.trim();
                      if (obj.textController.text.isNotEmpty) {
                        obj.sendMessage(
                            widget.id,
                            obj.textController.text,
                            widget.current,
                            widget.currentimage,
                            widget.tokken,
                            widget.currentname);
                        obj.textController.text = '';
                      }
                    },
                    child: const Center(
                      child: Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
