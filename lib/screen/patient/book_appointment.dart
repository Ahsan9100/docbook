// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:doc_bookr/screen/AppTheme/AppTheme.dart';
import 'package:doc_bookr/screen/custom_widgets/customwidgets.dart';

import 'package:doc_bookr/model/Appointment_Model.dart';
import 'package:doc_bookr/model/Doctor/Doctor_Model.dart';
import 'package:doc_bookr/model/Doctor/Doctor_Slots.dart';

import 'package:doc_bookr/screen/static_data/staticdata.dart';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

import 'package:uuid/uuid.dart';

class Calender extends StatefulWidget {
  final DoctorModel model;

  const Calender({
    Key? key,
    required this.model,
  }) : super(key: key);

  @override
  State<Calender> createState() => _CalenderState();
}

class _CalenderState extends State<Calender> {
  int index = -1;
  var month = DateFormat('MMMM').format(DateTime.now());
  DateTime date = DateTime.now();
  var height, width;
  DoctorSlot? slots;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F6FA), // Premium background
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "Book Appointment",
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          centerTitle: true,
          shadowColor: Colors.black.withOpacity(0.05),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Month Display
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 20, bottom: 10),
                child: Text(
                  month.toString(),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              // Date Picker Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: DatePicker(
                    DateTime.now(),
                    initialSelectedDate: DateTime.now(),
                    selectionColor: const Color(0xff0EBE7F),
                    selectedTextColor: Colors.white,
                    dateTextStyle: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    dayTextStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade600,
                    ),
                    onDateChange: (selectedDate) {
                      setState(() {
                        date = selectedDate;
                        month = DateFormat('MMMM').format(selectedDate);
                      });
                    },
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              // Slots Header
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Available Time",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Slots Grid
              SizedBox(
                height: height * 0.45,
                child: date.day.toString() + date.month.toString() + date.year.toString() !=
                        DateTime.now().day.toString() + DateTime.now().month.toString() + DateTime.now().year.toString()
                    ? _buildEmptyState()
                    : StreamBuilder(
                        stream: StaticData.firebase
                            .collection('slots')
                            .doc(widget.model.id)
                            .collection("slots")
                            .where("isAvailable", isEqualTo: true)
                            .snapshots(),
                        builder: (BuildContext context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center(child: CircularProgressIndicator(color: Color(0xff0EBE7F)));
                          }

                          if (snapshot.hasError) {
                            return Center(child: Text('Error: ${snapshot.error}'));
                          }

                          var now = DateTime.now();
                          DateFormat format = DateFormat("h:mm a");
                          var validDocs = snapshot.data!.docs.where((doc) {
                            try {
                              DoctorSlot slot = DoctorSlot.fromMap(doc.data() as Map<String, dynamic>);
                              DateTime parsedTime = format.parse(slot.startTime);
                              DateTime slotTime = DateTime(now.year, now.month, now.day, parsedTime.hour, parsedTime.minute);
                              return slotTime.isAfter(now);
                            } catch (e) {
                              return true;
                            }
                          }).toList();

                          if (validDocs.isEmpty) {
                            return _buildEmptyState();
                          }

                          return GridView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            physics: const BouncingScrollPhysics(),
                            itemCount: validDocs.length,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 12.0,
                              mainAxisSpacing: 12.0,
                              childAspectRatio: 2.5,
                            ),
                            itemBuilder: (context, i) {
                              DoctorSlot doctorSlot = DoctorSlot.fromMap(validDocs[i].data() as Map<String, dynamic>);
                              bool isSelected = index == i;
                              
                              return InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () {
                                  setState(() {
                                    slots = DoctorSlot.fromMap(validDocs[i].data() as Map<String, dynamic>);
                                    index = i;
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  decoration: BoxDecoration(
                                    color: isSelected ? null : Colors.white,
                                    gradient: isSelected
                                        ? const LinearGradient(
                                            colors: [Color(0xff0EBE7F), Color(0xff077A55)],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          )
                                        : null,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: isSelected ? Colors.transparent : Colors.grey.shade200,
                                      width: 1.5,
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: const Color(0xff0EBE7F).withOpacity(0.4),
                                              blurRadius: 10,
                                              offset: const Offset(0, 4),
                                            )
                                          ]
                                        : [],
                                  ),
                                  child: Center(
                                    child: Text(
                                      doctorSlot.startTime,
                                      style: TextStyle(
                                        color: isSelected ? Colors.white : Colors.black87,
                                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomBar(),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_busy, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            "No Slots Available",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          )
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: InkWell(
        onTap: () async {
          if (index != -1 && slots != null) {
            Navigator.pop(context);
            var uuid = const Uuid();
            var id = uuid.v4();
            AppointmentModel model = AppointmentModel(
              phonenumber: StaticData.patientmodel!.phonenumber,
              bio: widget.model.bio,
              id: id,
              imagepati: StaticData.patientmodel!.image,
              imagedoc: widget.model.image,
              patientid: StaticData.patientmodel!.id,
              doctorid: widget.model.id,
              doctername: widget.model.name,
              patientname: StaticData.patientmodel!.name,
              slotsid: slots!.id,
              time: slots!.startTime,
              createdtime: DateTime.now().microsecondsSinceEpoch,
              status: 1,
            );
            await StaticData.firebase.collection("appointment").doc(id).set(model.toMap());
            await StaticData.firebase.collection("slots").doc(widget.model.id).collection("slots").doc(slots!.id).update({"isAvailable": false});
            await StaticData.firebase.collection("doctor").doc(widget.model.id).update({
              "patientList": FieldValue.arrayUnion([StaticData.patientmodel!.id])
            });
            StaticData.sendNotifcation(
              "Appointment",
              "Send appointment request from ${StaticData.patientmodel!.name} at ${model.time}",
              widget.model.token,
            );
            Fluttertoast.showToast(
              msg: "Appointment request sent successfully!",
              backgroundColor: const Color(0xff0EBE7F),
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              fontSize: 17,
              timeInSecForIosWeb: 1,
              toastLength: Toast.LENGTH_LONG,
            );
          } else {
            Fluttertoast.showToast(
              msg: "Please select an appointment time!",
              backgroundColor: Colors.red,
              textColor: Colors.white,
              gravity: ToastGravity.BOTTOM,
              fontSize: 17,
              timeInSecForIosWeb: 1,
              toastLength: Toast.LENGTH_LONG,
            );
          }
        },
        child: Container(
          height: 55,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xff0EBE7F), Color(0xff077A55)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff0EBE7F).withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 6),
              )
            ],
          ),
          child: const Center(
            child: Text(
              "Confirm Appointment",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
