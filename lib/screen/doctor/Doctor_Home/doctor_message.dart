// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:doc_bookr/controller/Doctor/Doctor_Chat_Controller.dart';
import 'package:doc_bookr/screen/AppTheme/AppTheme.dart';
import 'package:doc_bookr/screen/custom_widgets/customwidgets.dart';
import 'package:doc_bookr/model/message.dart';
import 'package:doc_bookr/screen/doctor/message/chatscreen.dart';
import 'package:doc_bookr/screen/doctor/message/m_date_util.dart';
import 'package:doc_bookr/screen/static_data/staticdata.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class DoctorMessagesScreen extends StatefulWidget {
  const DoctorMessagesScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<DoctorMessagesScreen> createState() => _DoctorMessagesScreenState();
}

class _DoctorMessagesScreenState extends State<DoctorMessagesScreen> {
  @override
  void initState() {
    Get.put(DoctorChatController());
    StaticData.updatedoctorprofile()
        .then((value) => DoctorChatController.to.getpatient());
    super.initState();
  }

  var height, width;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;

    return GetBuilder<DoctorChatController>(builder: (obj) {
      return Scaffold(
        backgroundColor: const Color(0xffF5F7FA), // Light premium background
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Modern Header
                Container(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.02),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xffF5F7FA),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            size: width * 0.05,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      SizedBox(width: width * 0.04),
                      Text(
                        "Messages",
                        style: TextStyle(
                          fontSize: height * 0.03,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.02),

                // Chat List
                obj.patientList.isEmpty
                    ? SizedBox(
                        height: height * 0.7,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.chat_bubble_outline_rounded, size: 80, color: Colors.grey.shade300),
                              const SizedBox(height: 16),
                              Text(
                                "No conversations yet!",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: obj.patientList.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return StreamBuilder(
                              stream: StaticData.firebase
                                  .collection('chatroom')
                                  .doc(StaticData.chatRoomId(
                                      obj.patientList[index].id,
                                      StaticData.doctorModel!.id))
                                  .collection("chats")
                                  .orderBy("sent", descending: true)
                                  .snapshots(),
                              builder: (BuildContext context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const Center(
                                      child: CircularProgressIndicator(color: Color(0xff0EBE7F)));
                                }

                                if (snapshot.hasError) {
                                  print("Error: /${snapshot.error}");
                                  return Text('Error: /${snapshot.error}');
                                }
                                Message? message;
                                if (snapshot.data!.docs.isNotEmpty) {
                                  message = Message.fromJson(
                                      snapshot.data!.docs[0].data());
                                }

                                List<Message> unread = snapshot.data!.docs
                                    .map((doc) => Message.fromJson(doc.data()))
                                    .where((message) => message.read == "")
                                    .where((message1) =>
                                        message1.fromId !=
                                        StaticData.doctorModel!.id)
                                    .toList();

                                bool isEmptyChat = snapshot.data!.docs.isEmpty && message == null;

                                return Padding(
                                  padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: 6),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.03),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: ListTile(
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => ChatScreen(
                                                dmodel: StaticData.doctorModel,
                                                pModel: obj.patientList[index],
                                                image: obj.patientList[index].image,
                                                name: obj.patientList[index].name,
                                                id: obj.patientList[index].id,
                                                current: StaticData.doctorModel!.id,
                                                currentimage: StaticData.doctorModel!.image,
                                                currentname: StaticData.doctorModel!.name,
                                                tokken: obj.patientList[index].token,
                                              ),
                                            ));
                                      },
                                      leading: Stack(
                                        children: [
                                          CircleAvatar(
                                            radius: 28,
                                            backgroundColor: Colors.grey.shade200,
                                            backgroundImage: NetworkImage(obj.patientList[index].image),
                                          ),
                                          Positioned(
                                            right: 0,
                                            bottom: 2,
                                            child: Container(
                                              height: 14,
                                              width: 14,
                                              decoration: BoxDecoration(
                                                color: const Color(0xff0EBE7F),
                                                shape: BoxShape.circle,
                                                border: Border.all(color: Colors.white, width: 2),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      title: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              obj.patientList[index].name,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: width * 0.042,
                                                color: Colors.black87,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          if (!isEmptyChat)
                                            Text(
                                              MyDateUtil.getMessageTime(context: context, time: message!.sent!),
                                              style: TextStyle(
                                                fontSize: width * 0.03,
                                                color: unread.isNotEmpty ? const Color(0xff0EBE7F) : Colors.grey.shade500,
                                                fontWeight: unread.isNotEmpty ? FontWeight.bold : FontWeight.normal,
                                              ),
                                            ),
                                        ],
                                      ),
                                      subtitle: Padding(
                                        padding: const EdgeInsets.only(top: 4.0),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                isEmptyChat ? "Tap to start chatting..." : "${message!.msg}",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: width * 0.035,
                                                  color: unread.isNotEmpty ? Colors.black87 : Colors.grey.shade500,
                                                  fontWeight: unread.isNotEmpty ? FontWeight.w600 : FontWeight.normal,
                                                ),
                                              ),
                                            ),
                                            if (unread.isNotEmpty)
                                              Container(
                                                padding: const EdgeInsets.all(6),
                                                decoration: const BoxDecoration(
                                                  color: Color(0xff0EBE7F),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Text(
                                                  unread.length < 99 ? "${unread.length}" : "99+",
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              });
                        },
                      ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
