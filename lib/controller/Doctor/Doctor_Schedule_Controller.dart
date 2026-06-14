import 'package:doc_bookr/services/cloudinary_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class DoctorSchedule extends GetxController {
  static DoctorSchedule get to => Get.find();
  XFile? hpickedFile;
  String? link;

  pickImage(ImageSource source, context) async {
    var pickedImage = await ImagePicker().pickImage(source: source);
    update();
    if (pickedImage != null) {
      hpickedFile = pickedImage;
      Navigator.pop(context);
      update();
    }
    print("xfileimage$hpickedFile");
    return hpickedFile;
  }

  Future<String?> uploadImage(String id) async {
    if (hpickedFile == null) {
      Fluttertoast.showToast(
        msg: "Please select an image first!",
        backgroundColor: Colors.orange,
        textColor: Colors.white,
        gravity: ToastGravity.BOTTOM,
        fontSize: 17,
        timeInSecForIosWeb: 1,
        toastLength: Toast.LENGTH_LONG,
      );
      return null;
    }

    final url = await CloudinaryService.uploadImage(hpickedFile!);
    if (url != null) {
      link = url;
      Fluttertoast.showToast(
        msg: "Image uploaded successfully!",
        backgroundColor: Colors.green,
        textColor: Colors.white,
        gravity: ToastGravity.BOTTOM,
        fontSize: 17,
        timeInSecForIosWeb: 1,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
    return url;
  }
}
