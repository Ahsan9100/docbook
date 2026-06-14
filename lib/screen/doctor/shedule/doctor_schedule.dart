import 'package:doc_bookr/screen/doctor/shedule/doctor_cancel_schedule.dart';
import 'package:doc_bookr/screen/doctor/shedule/doctor_complete_schedule.dart';
import 'package:doc_bookr/screen/doctor/shedule/doctor_confirm_schedule.dart';
import 'package:doc_bookr/screen/doctor/shedule/doctor_upcoming_schedule.dart';
import 'package:flutter/material.dart';

class DoctorScheduleScreen extends StatefulWidget {
  const DoctorScheduleScreen({super.key});

  @override
  State<DoctorScheduleScreen> createState() => _DoctorScheduleScreenState();
}

class _DoctorScheduleScreenState extends State<DoctorScheduleScreen> {
  int _buttonIndex = 0;
  final _scheduleWidgets = [
    const DoctorUpcomingSchedule(),
    const DoctorCanceledSchedule(),
    const DoctorConfirmSchedule(),
    const DoctorCompleteSchedule(),
  ];
  var height, width;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;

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
                      "Schedule",
                      style: TextStyle(
                        fontSize: height * 0.03,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.03),

              // Modern Custom Segmented Control (Tabs)
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.04),
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildTabButton(0, "Pending"),
                      _buildTabButton(1, "Canceled"),
                      _buildTabButton(2, "Confirmed"),
                      _buildTabButton(3, "Completed"),
                    ],
                  ),
                ),
              ),
              SizedBox(height: height * 0.03),

              // Tab Content
              _scheduleWidgets[_buttonIndex],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton(int index, String title) {
    bool isSelected = _buttonIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _buttonIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(25),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.012),
        margin: const EdgeInsets.only(right: 4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff0EBE7F) : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xff0EBE7F).withOpacity(0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ]
              : [],
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: width * 0.035,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? Colors.white : Colors.grey.shade600,
            ),
          ),
        ),
      ),
    );
  }
}
