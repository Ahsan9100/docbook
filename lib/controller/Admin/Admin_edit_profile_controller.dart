import 'dart:io';

import 'package:doc_bookr/services/cloudinary_service.dart';
import 'package:doc_bookr/screen/static_data/staticdata.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AdminProfileController extends GetxController {
  static AdminProfileController get to => Get.find();

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool passToggle = false;
  String? image;
  File? file;
  String link = "";
  initalizedata() {
    name.text = StaticData.adminModel!.name;
    email.text = StaticData.adminModel!.email;
    password.text = StaticData.adminModel!.password;
    image = StaticData.adminModel!.image;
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
      await uploadImage(StaticData.adminModel!.id.toString()).then((value) {
        changeEmailAndPassword(email.text, password.text).then((value1) {
          StaticData.firebase
              .collection("admin")
              .doc(StaticData.adminModel!.id.toString())
              .update({
            "name": name.text,
            "email": email.text,
            "password": password.text,
            "image": value
          });
        }).then((value) {
          StaticData.updateadminprofile().then((value) {
            initalizedata();
          });
        });
      });
    } else {
      changeEmailAndPassword(email.text, password.text).then((value1) {
        StaticData.firebase
            .collection("admin")
            .doc(StaticData.adminModel!.id.toString())
            .update({
          "name": name.text,
          "email": email.text,
          "password": password.text,
        });
        print("update data");
      }).then((value) {
        StaticData.updateadminprofile().then((value) {
          initalizedata();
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
}
