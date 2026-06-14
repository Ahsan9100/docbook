import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doc_bookr/screen/static_data/staticdata.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/message.dart';

class ChatController extends GetxController {
  static ChatController get my => Get.find();
  static FirebaseFirestore firestore = FirebaseFirestore.instance;

  bool showEmoji = false;
  final textController = TextEditingController();
  List<Message> list = [];
  Stream<QuerySnapshot<Map<String, dynamic>>> getLastMessage(String chatid) {
    return firestore
        .collection('chatroom')
        .doc(chatid)
        .collection('chats')
        .orderBy('sent', descending: true)
        .limit(1)
        .snapshots();
  }

  // Stream<QuerySnapshot<Map<String, dynamic>>> getUserInfo(String id) {
  //   return firestore
  //       .collection('Admin')
  //       .where('id', isEqualTo: id)
  //       .snapshots();
  // }

  Stream<QuerySnapshot<Map<String, dynamic>>> getAllMessages(String chatid) {
    return firestore
        .collection('chatroom')
        .doc(chatid)
        .collection('chats')
        .orderBy('sent', descending: true)
        .snapshots();
  }

  Future<void> updateMessageReadStatus(Message message, String chatid) async {
    firestore
        .collection('chatroom')
        .doc(chatid)
        .collection('chats')
        .doc(message.sent)
        .update({'read': DateTime.now().millisecondsSinceEpoch.toString()});
  }

  Future<void> deleteMessage(Message message, String chatid) async {
    await firestore
        .collection('chatroom')
        .doc(chatid)
        .collection('chats')
        .doc(message.sent)
        .delete();
  }

  Future<void> sendMessage(String rid, String msg, String from, String image,
      String tokken, String name) async {
    // Ensure the new message's time is always sequentially after the latest message 
    // to fix the issue where out-of-sync device times cause messages to appear out of order.
    int currentTime = DateTime.now().millisecondsSinceEpoch;
    if (list.isNotEmpty) {
      int lastMessageTime = int.tryParse(list.first.sent ?? '0') ?? 0;
      if (currentTime <= lastMessageTime) {
        currentTime = lastMessageTime + 1;
      }
    }
    
    //message sending time (also used as id)
    final time = currentTime.toString();

    //message to send
    final Message message =
        Message(toId: rid, msg: msg, read: '', fromId: from, sent: time);

    final ref = firestore
        .collection('chatroom')
        .doc(StaticData.chatRoomId(rid, from))
        .collection('chats');
    await ref.doc(time).set(message.toJson()).then((value) {});
    StaticData.sendNotifcation(name, msg, tokken);
  }
}
