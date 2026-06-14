import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:crypto/crypto.dart';

class CloudinaryService {
  static const String cloudName = 'dp81jvybp';
  static const String apiKey = '935797218137214';
  static const String apiSecret = 'uoPsLkHrT-WxZirc8RqrpEPQcRM';

  /// Upload image to Cloudinary and return download URL
  /// Returns null if upload fails
  static Future<String?> uploadImage(XFile imageFile) async {
    try {
      final uri = Uri.parse(
          'https://api.cloudinary.com/v1_1/$cloudName/image/upload');

      final bytes = await imageFile.readAsBytes();

      String timestamp = (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString();
      String stringToSign = 'timestamp=$timestamp$apiSecret';
      String signature = sha1.convert(utf8.encode(stringToSign)).toString();

      final request = http.MultipartRequest('POST', uri)
        ..fields['api_key'] = apiKey
        ..fields['timestamp'] = timestamp
        ..fields['signature'] = signature
        ..files.add(http.MultipartFile.fromBytes(
          'file',
          bytes,
          filename: imageFile.name,
        ));

      final response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final json = jsonDecode(responseBody);
        final url = json['secure_url'] as String;
        print('Cloudinary upload successful: $url');
        return url;
      } else {
        print('Cloudinary upload failed: $responseBody');
        Fluttertoast.showToast(
          msg: 'Image upload failed! Please try again.',
          backgroundColor: Colors.red,
          textColor: Colors.white,
          gravity: ToastGravity.BOTTOM,
          fontSize: 17,
          timeInSecForIosWeb: 1,
          toastLength: Toast.LENGTH_LONG,
        );
        return null;
      }
    } catch (e) {
      print('Cloudinary upload error: ${e.toString()}');
      Fluttertoast.showToast(
        msg: 'Upload error: ${e.toString()}',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.BOTTOM,
        fontSize: 17,
        timeInSecForIosWeb: 1,
        toastLength: Toast.LENGTH_LONG,
      );
      return null;
    }
  }
}
