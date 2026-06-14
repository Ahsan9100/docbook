import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:crypto/crypto.dart';

void main() async {
  const String cloudName = 'dp81jvybp';
  const String apiKey = '935797218137214';
  const String apiSecret = 'uoPsLkHrT-WxZirc8RqrpEPQcRM';
  
  final uri = Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');
  
  // Dummy 1x1 pixel PNG
  final bytes = base64Decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=');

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
      filename: 'test.png',
    ));

  final response = await request.send();
  final responseBody = await response.stream.bytesToString();

  print('Status: ${response.statusCode}');
  print('Response: $responseBody');
}
