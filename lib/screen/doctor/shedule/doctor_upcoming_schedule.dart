import 'package:doc_bookr/screen/custom_widgets/customwidgets.dart';
import 'package:doc_bookr/model/Appointment_Model.dart';
import 'package:doc_bookr/screen/static_data/staticdata.dart';
import 'package:flutter/material.dart';

class DoctorUpcomingSchedule extends StatefulWidget {
  const DoctorUpcomingSchedule({Key? key}) : super(key: key);

  @override
  State<DoctorUpcomingSchedule> createState() => _DoctorUpcomingScheduleState();
}

class _DoctorUpcomingScheduleState extends State<DoctorUpcomingSchedule> {
  var height, width;

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return SizedBox(
        height: height * 0.7,
        width: width,
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: StreamBuilder(
                stream: StaticData.firebase
                    .collection('appointment')
                    .where("doctorid", isEqualTo: StaticData.doctorModel!.id)
                    .where("status", isEqualTo: 1)
                    .snapshots(),
                builder: (BuildContext context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: Color(0xff0EBE7F)));
                  }

                  if (snapshot.hasError) {
                    print("Error: /${snapshot.error}");
                    return Text('Error: /${snapshot.error}');
                  }

                  AppointmentModel? model;
                  if (snapshot.data!.docs.isNotEmpty) {
                    print('snapshot.data!.docs.length/${snapshot.data!.docs.length}');
                  }
                  return snapshot.data!.docs.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.event_busy, size: 80, color: Colors.grey.shade300),
                              const SizedBox(height: 16),
                              Text(
                                "No Pending Appointments",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: snapshot.data!.docs.length,
                          itemBuilder: (context, index) {
                            model = AppointmentModel.fromMap(
                                snapshot.data!.docs[index].data());
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.04),
                                      blurRadius: 15,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    // Patient Info Section
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 26,
                                          backgroundColor: Colors.grey.shade200,
                                          backgroundImage: NetworkImage(model!.imagepati),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                model!.patientname,
                                                style: TextStyle(
                                                  fontSize: width * 0.045,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                model!.phonenumber,
                                                style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: width * 0.035,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // Status Badge
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: Colors.orange.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(15),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(Icons.pending, color: Colors.orange, size: 14),
                                              const SizedBox(width: 4),
                                              Text(
                                                "Pending",
                                                style: TextStyle(
                                                  color: Colors.orange.shade700,
                                                  fontSize: width * 0.03,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                                      child: Divider(color: Colors.grey.shade200, height: 1),
                                    ),
                                    // Date and Time Section
                                    Row(
                                      children: [
                                        _buildDateTimeBadge(
                                          Icons.calendar_month_rounded,
                                          StaticData.formatMicrosecondsSinceEpoch(model!.createdtime),
                                          Colors.blue.withOpacity(0.1),
                                          Colors.blue.shade700,
                                        ),
                                        const SizedBox(width: 12),
                                        _buildDateTimeBadge(
                                          Icons.access_time_rounded,
                                          model!.time,
                                          Colors.purple.withOpacity(0.1),
                                          Colors.purple.shade700,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 20),
                                    // Action Buttons
                                    Row(
                                      children: [
                                        Expanded(
                                          child: InkWell(
                                            onTap: () {
                                              model = AppointmentModel.fromMap(snapshot.data!.docs[index].data());
                                              StaticData.firebase.collection("appointment").doc(model!.id).update({"status": 0});
                                              StaticData.getpatienttokken(model!.patientid).then((value) {
                                                StaticData.sendNotifcation("Appointment cancel", "${model!.doctername} Cancelled Your Appointment at ${model!.time}", value);
                                              });
                                              StaticData.firebase.collection("slots").doc(model!.doctorid).collection("slots").doc(model!.slotsid).update({"isAvailable": true});
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 14),
                                              decoration: BoxDecoration(
                                                color: Colors.red.withOpacity(0.08),
                                                borderRadius: BorderRadius.circular(15),
                                              ),
                                              child: const Center(
                                                child: Text(
                                                  "Cancel",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: InkWell(
                                            onTap: () {
                                              model = AppointmentModel.fromMap(snapshot.data!.docs[index].data());
                                              StaticData.firebase.collection("appointment").doc(model!.id).update({"status": 2});
                                              StaticData.getpatienttokken(model!.patientid).then((value) {
                                                StaticData.sendNotifcation("Appointment", "${model!.doctername} Confirmed Your Appointment at ${model!.time}", value);
                                              });
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 14),
                                              decoration: BoxDecoration(
                                                gradient: const LinearGradient(
                                                  colors: [Color(0xff0EBE7F), Color(0xff077A55)],
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                ),
                                                borderRadius: BorderRadius.circular(15),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: const Color(0xff0EBE7F).withOpacity(0.3),
                                                    blurRadius: 8,
                                                    offset: const Offset(0, 4),
                                                  )
                                                ],
                                              ),
                                              child: const Center(
                                                child: Text(
                                                  "Accept",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                })));
  }

  Widget _buildDateTimeBadge(IconData icon, String text, Color bgColor, Color iconColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 16),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: iconColor,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
