// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:doc_bookr/screen/AppTheme/AppTheme.dart';
import 'package:doc_bookr/screen/custom_widgets/customwidgets.dart';

import 'package:doc_bookr/model/Doctor/Doctor_Model.dart';
import 'package:doc_bookr/model/Doctor/Doctor_Slots.dart';

import 'package:doc_bookr/screen/static_data/staticdata.dart';

import 'package:flutter/material.dart';

import 'package:intl/intl.dart';

class DocSloDate extends StatefulWidget {
  final DoctorModel model;

  const DocSloDate({
    Key? key,
    required this.model,
  }) : super(key: key);

  @override
  State<DocSloDate> createState() => _DocSloDateState();
}

class _DocSloDateState extends State<DocSloDate> {
  int index = -1;
  var month = DateFormat('MMMM').format(DateTime.now());
  DateTime date = DateTime.now();
  var height, width;
  DoctorSlot? DocSloDate;
  @override
  Widget build(BuildContext context) {
    print("doctot data ${widget.model}");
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
            "Slots",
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
                  "Slots",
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
                height: height * 0.48,
                child: date.day.toString() + date.month.toString() + date.year.toString() !=
                        DateTime.now().day.toString() + DateTime.now().month.toString() + DateTime.now().year.toString()
                    ? _buildEmptyState()
                    : StreamBuilder(
                        stream: StaticData.firebase
                            .collection('slots')
                            .doc(widget.model.id)
                            .collection("slots")
                            // .where("isAvailable", isEqualTo: true)
                            .snapshots(),
                        builder: (BuildContext context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center(child: CircularProgressIndicator(color: Color(0xff0EBE7F)));
                          }

                          if (snapshot.hasError) {
                            return Center(child: Text('Error: ${snapshot.error}'));
                          }

                          if (snapshot.data!.docs.isEmpty) {
                            return _buildEmptyState();
                          }

                          return GridView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            physics: const BouncingScrollPhysics(),
                            itemCount: snapshot.data!.docs.length,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 12.0,
                              mainAxisSpacing: 12.0,
                              childAspectRatio: 2.5,
                            ),
                            itemBuilder: (context, i) {
                              DoctorSlot doctorSlot = DoctorSlot.fromMap(snapshot.data!.docs[i].data());
                              bool isSelected = index == i;
                              bool isAvailable = doctorSlot.isAvailable;
                              
                              return InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () {
                                  // In the original, this did nothing or setState for index.
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  decoration: BoxDecoration(
                                    color: !isAvailable
                                        ? Colors.red.withOpacity(0.1)
                                        : isSelected
                                            ? null
                                            : Colors.white,
                                    gradient: isAvailable && isSelected
                                        ? const LinearGradient(
                                            colors: [Color(0xff0EBE7F), Color(0xff077A55)],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          )
                                        : null,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: !isAvailable
                                          ? Colors.red.withOpacity(0.3)
                                          : isSelected
                                              ? Colors.transparent
                                              : Colors.grey.shade200,
                                      width: 1.5,
                                    ),
                                    boxShadow: isAvailable && isSelected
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
                                        color: !isAvailable
                                            ? Colors.red.shade700
                                            : isSelected
                                                ? Colors.white
                                                : Colors.black87,
                                        fontWeight: isSelected || !isAvailable ? FontWeight.bold : FontWeight.w600,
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
            "No Slots",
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
}
