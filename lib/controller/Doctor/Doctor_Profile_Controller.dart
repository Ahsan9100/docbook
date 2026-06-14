import 'package:doc_bookr/services/cloudinary_service.dart';
import 'package:doc_bookr/model/Doctor/Doctor_Model.dart';
import 'package:doc_bookr/model/Patient/Patient_Model.dart';

import 'package:doc_bookr/screen/static_data/staticdata.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'package:doc_bookr/model/Doctor/Doctor_Slots.dart';

class DoctorProfileController extends GetxController {
  String? id;
  static DoctorProfileController get to => Get.find();
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phonenumber = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController specilest = TextEditingController();
  TextEditingController bio = TextEditingController();
  TextEditingController about = TextEditingController();
  TextEditingController password = TextEditingController();
  // String dropdown = "Select Category";
  String patientimage = '';
  TextEditingController patientname = TextEditingController();
  TextEditingController patientemail = TextEditingController();
  TextEditingController patientphonenumber = TextEditingController();
  TextEditingController fee = TextEditingController();

  patientDprofile(PatientModel model) {
    patientimage = model.image;
    patientname.text = model.name;
    patientemail.text = model.email;
    patientphonenumber.text = model.phonenumber;
    update();
  }

  clearprofile() {
    patientemail.clear();
    patientname.clear();
    patientphonenumber.clear();
    patientimage = "";
    update();
  }

  initalizedata(DoctorModel doctorModel) {
    id = doctorModel.id;
    hpickedFile = null;
    name.text = doctorModel.name;
    email.text = doctorModel.email;
    password.text = doctorModel.password;
    image = doctorModel.image;
    phonenumber.text = doctorModel.phonenumber;
    address.text = doctorModel.address;
    specilest.text = doctorModel.experience;
    bio.text = doctorModel.bio;
    about.text = doctorModel.about;
    startTime = doctorModel.starttime;
    endTime = doctorModel.endtime;
    fee.text = doctorModel.fee.toString();
    dropdown = doctorModel.category;
    maxAppointmentDuration = doctorModel.maxAppointmentDuration;
    update();
  }

  Future<void> adminUpdateprofile(context) async {
    print("isdgfeyregh");
    if (hpickedFile != null) {
      await uploadImage(id.toString()).then((value) {
        changeEmailAndPassword(email.text, password.text).then((value1) {
          StaticData.firebase.collection("doctor").doc(id.toString()).update({
            "name": name.text,
            "email": email.text,
            "phonenumber": phonenumber.text,
            "address": address.text,
            "specialty": specilest.text,
            "bio": bio.text,
            "category": dropdown,
            "fee": double.tryParse(fee.text) ?? 0.0,
            "about": about.text,
            "starttime": startTime,
            "endtime": endTime,
            "maxAppointmentDuration": maxAppointmentDuration,
            "password": password.text,
            "image": value
          }).then((_) async {
            await _regenerateSlots(id.toString(), name.text);
          }).then((value) {
            Navigator.pop(context);
            Fluttertoast.showToast(
              msg: "Profile Update Sucessfully",
              backgroundColor: const Color(0xff0EBE7F),
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              fontSize: 17,
              timeInSecForIosWeb: 1,
              toastLength: Toast.LENGTH_LONG,
            );
          });
        });
      });
    } else {
      changeEmailAndPassword(email.text, password.text).then((value1) {
        StaticData.firebase.collection("doctor").doc(id.toString()).update({
          "name": name.text,
          "email": email.text,
          "phonenumber": phonenumber.text,
          "address": address.text,
          "specialty": specilest.text,
          "bio": bio.text,
          "category": dropdown,
          "about": about.text,
          "starttime": startTime,
          "fee": double.tryParse(fee.text) ?? 0.0,
          "endtime": endTime,
          "maxAppointmentDuration": maxAppointmentDuration,
          "password": password.text,
        }).then((_) async {
          await _regenerateSlots(id.toString(), name.text);
        });
        print("update data");
      }).then((value) {
        Navigator.pop(context);
        Fluttertoast.showToast(
          msg: "Profile update Sucessfully",
          backgroundColor: const Color(0xff0EBE7F),
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          fontSize: 17,
          timeInSecForIosWeb: 1,
          toastLength: Toast.LENGTH_LONG,
        );
      });
    }
  }

  bool passToggle = false;
  String? image;
  String link = "";
  String? startTime;
  String? endTime;
  int? maxAppointmentDuration;

  int? index = 1;
  int? duration;
  List<String> time = ["10", "20", "30"];
  updateduration(int a) {
    duration = a;
    maxAppointmentDuration = int.tryParse(time[a]);
    update();
  }

  XFile? hpickedFile;

  pickImage(ImageSource source) async {
    var pickedImage = await ImagePicker().pickImage(source: source);
    update();
    if (pickedImage != null) {
      hpickedFile = pickedImage;
      update();
    }
    print("xfileimage$hpickedFile");
    return hpickedFile;
  }

  Future<void> updateprofile() async {
    if (hpickedFile != null) {
      await uploadImage(id.toString()).then((value) {
        changeEmailAndPassword(email.text, password.text).then((value1) {
          StaticData.firebase.collection("doctor").doc(id.toString()).update({
            "name": name.text,
            "email": email.text,
            "phonenumber": phonenumber.text,
            "address": address.text,
            "specialty": specilest.text,
            "bio": bio.text,
            "category": dropdown,
            "fee": double.tryParse(fee.text) ?? 0.0,
            "about": about.text,
            "starttime": startTime,
            "endtime": endTime,
            "maxAppointmentDuration": maxAppointmentDuration,
            "password": password.text,
            "image": value
          }).then((_) async {
            await _regenerateSlots(id.toString(), name.text);
          });
        }).then((value) {
          StaticData.updatedoctorprofile().then((value) {
            initalizedata(StaticData.doctorModel!);
            Fluttertoast.showToast(
              msg: "Profile Update Sucessfully",
              backgroundColor: const Color(0xff0EBE7F),
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              fontSize: 17,
              timeInSecForIosWeb: 1,
              toastLength: Toast.LENGTH_LONG,
            );
          });
        });
      });
    } else {
      changeEmailAndPassword(email.text, password.text).then((value1) {
        StaticData.firebase.collection("doctor").doc(id.toString()).update({
          "name": name.text,
          "email": email.text,
          "phonenumber": phonenumber.text,
          "address": address.text,
          "specialty": specilest.text,
          "bio": bio.text,
          "category": dropdown,
          "about": about.text,
          "starttime": startTime,
          "fee": double.tryParse(fee.text) ?? 0.0,
          "endtime": endTime,
          "maxAppointmentDuration": maxAppointmentDuration,
          "password": password.text,
        }).then((_) async {
            await _regenerateSlots(id.toString(), name.text);
        });
        print("update data");
      }).then((value) {
        StaticData.updatedoctorprofile().then((value) {
          initalizedata(StaticData.doctorModel!);
          Fluttertoast.showToast(
            msg: "Profile Update Sucessfully",
            backgroundColor: Color(0xff0EBE7F),
            textColor: Colors.white,
            gravity: ToastGravity.CENTER,
            fontSize: 17,
            timeInSecForIosWeb: 1,
            toastLength: Toast.LENGTH_LONG,
          );
        });
      });
    }
  }

  Future<String> uploadImage(String id) async {
    if (hpickedFile == null) return link;
    final url = await CloudinaryService.uploadImage(hpickedFile!);
    if (url != null) {
      link = url;
    }
    return link;
  }

  Future<void> changeEmailAndPassword(
      String newEmail, String newPassword) async {
    try {
      User? user = StaticData.auth.currentUser;

      if (user != null) {
        await user.updateEmail(newEmail);
        print("Email updated successfully to $newEmail");

        await user.updatePassword(newPassword);
        print("Password updated successfully");
      } else {
        print("User not signed in.");
      }
    } catch (error) {
      print("Error updating email and password: $error");
    }
  }

  String dropdown = "Select Category";

  void dropdownupdate(String s) {
    dropdown = s;
    update();
  }

  Future<void> _regenerateSlots(String doctorid, String doctorname) async {
    if (startTime == null || endTime == null || maxAppointmentDuration == null) return;
    
    // delete old slots
    QuerySnapshot subcollectionSnapshot = await StaticData.firebase
        .collection("slots")
        .doc(doctorid)
        .collection("slots")
        .get();
    for (var doc in subcollectionSnapshot.docs) {
      await doc.reference.delete();
    }

    // create new slots
    DateTime? currentStartTime;
    DateFormat format = DateFormat("h:mm a", 'en_US');
    try {
      currentStartTime = parseTime(startTime!);
    } catch (e) {
      print('Error parsing time: $e');
    }

    DateTime parsedEndTime = parseTime(endTime!);
    if (parsedEndTime.isBefore(currentStartTime!)) {
      parsedEndTime = parsedEndTime.add(const Duration(days: 1));
    }
    
    int slotId = 0;
    while (currentStartTime!.isBefore(parsedEndTime)) {
      DateTime currentEndTime =
          currentStartTime.add(Duration(minutes: maxAppointmentDuration!));
      var uuid = const Uuid();
      var sid = uuid.v4();
      DoctorSlot doctorSlot = DoctorSlot(
        index: slotId++,
        date: currentStartTime.microsecondsSinceEpoch,
        doctorid: doctorid,
        doctorname: doctorname,
        id: sid.toString(),
        startTime: format.format(currentStartTime),
        endTime: format.format(currentEndTime),
        isAvailable: true,
      );

      await StaticData.firebase
          .collection("slots")
          .doc(doctorid)
          .collection("slots")
          .doc(sid.toString())
          .set(doctorSlot.toMap());

      currentStartTime = currentEndTime;
    }
  }

  DateTime parseTime(String time) {
    try {
      time = time.trim();
      time = time.replaceAll(RegExp(r'[^a-zA-Z0-9 :]'), '');
      DateFormat format = DateFormat("h:mm a");
      return format.parse(time);
    } catch (e) {
      print('Error parsing time: $e');
      rethrow;
    }
  }
}
