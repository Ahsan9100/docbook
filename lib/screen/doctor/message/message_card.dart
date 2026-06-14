// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable

import 'package:doc_bookr/controller/Chat_Controller.dart';
import 'package:doc_bookr/model/message.dart';
import 'package:doc_bookr/screen/doctor/message/m_date_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';

class MessageCard extends StatefulWidget {
  const MessageCard({
    Key? key,
    required this.message,
    required this.chatID,
    required this.current,
  }) : super(key: key);

  final Message message;
  final String chatID;
  final String current;

  @override
  State<MessageCard> createState() => _MessageCardState();
}

class _MessageCardState extends State<MessageCard> {
  var height, width;

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    bool isMe = widget.current == widget.message.fromId;
    return InkWell(
        onLongPress: () {
          _showBottomSheet(isMe);
        },
        child: isMe ? _greenMessage() : _blueMessage());
  }

  Widget _blueMessage() {
    if (widget.message.read!.isEmpty) {
      ChatController.my.updateMessageReadStatus(widget.message, widget.chatID);
    }

    return Container(
      alignment: Alignment.centerLeft,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.only(right: 60),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
              bottomLeft: Radius.circular(5),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.message.msg!,
                style: TextStyle(
                  fontSize: width * 0.04,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                MyDateUtil.getMessageTime(context: context, time: widget.message.sent!),
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _greenMessage() {
    return Container(
      alignment: Alignment.centerRight,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.only(left: 60),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xff0EBE7F), Color(0xff077A55)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(5),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff0EBE7F).withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                widget.message.msg!,
                style: TextStyle(
                  fontSize: width * 0.04,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    MyDateUtil.getMessageTime(context: context, time: widget.message.sent!),
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    widget.message.read!.isNotEmpty ? Icons.done_all : Icons.done,
                    color: widget.message.read!.isNotEmpty ? Colors.blue.shade200 : Colors.white70,
                    size: 14,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showBottomSheet(bool isMe) {
    showModalBottomSheet(
        backgroundColor: Colors.white,
        context: context,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20), topRight: Radius.circular(20))),
        builder: (_) {
          return ListView(
            shrinkWrap: true,
            children: [
              Container(
                height: 4,
                margin: EdgeInsets.symmetric(
                    vertical: height * .015, horizontal: width * .4),
                decoration: BoxDecoration(
                    color: Colors.grey, borderRadius: BorderRadius.circular(8)),
              ),
              OptionItem(
                  icon: Icon(Icons.copy_all_rounded,
                      color: Colors.black, size: width * 0.04),
                  name: 'Copy Text',
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(
                      text: widget.message.msg!,
                    )).then((value) {
                      Navigator.pop(context);
                    });
                  }),
              if (isMe)
                Divider(
                  color: Colors.black,
                  endIndent: width * .04,
                  indent: width * .04,
                ),
              if (isMe)
                OptionItem(
                    icon: Icon(Icons.delete,
                        color: Colors.black, size: width * 0.04),
                    name: 'Delete Message',
                    onTap: () async {
                      if (mounted) {
                        Navigator.pop(context);
                        await ChatController.my
                            .deleteMessage(widget.message, widget.chatID)
                            .then((value) {
                          // showtoast('Supprimé');
                        });
                      }
                    }),
              Divider(
                color: Colors.black,
                endIndent: width * .04,
                indent: width * .04,
              ),
              OptionItem(
                  icon: const Icon(
                    Icons.remove_red_eye,
                    color: Colors.black,
                  ),
                  name:
                      'Sent At: ${MyDateUtil.getMessageTime(context: context, time: widget.message.sent!)}',
                  onTap: () {}),
              OptionItem(
                  icon: const Icon(
                    Icons.remove_red_eye,
                    color: Colors.black,
                  ),
                  name: widget.message.read!.isEmpty
                      ? 'Read At: Not seen yet'
                      : 'Read At: ${MyDateUtil.getMessageTime(context: context, time: widget.message.read!)}',
                  onTap: () {}),
            ],
          );
        });
  }
}

class OptionItem extends StatelessWidget {
  final Icon icon;
  final String name;
  final VoidCallback onTap;

  OptionItem({
    Key? key,
    required this.icon,
    required this.name,
    required this.onTap,
  }) : super(key: key);

  var height, width;

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return InkWell(
        onTap: () => onTap(),
        child: Padding(
          padding: EdgeInsets.only(
              left: width * .05, top: height * .015, bottom: height * .015),
          child: Row(children: [
            icon,
            Flexible(
                child: Text('    $name',
                    style: TextStyle(
                        fontSize: width * 0.04,
                        color: Colors.black,
                        letterSpacing: 0.5)))
          ]),
        ));
  }
}
