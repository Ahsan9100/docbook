import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:googleapis_auth/auth_io.dart';

class AccessTokenService {
  static const List<String> scopes = [
    "https://www.googleapis.com/auth/firebase.messaging"
  ];
  
  static String? _projectId;
  
  static String? get projectId => _projectId;

  static Future<String?> getAccessToken() async {
    try {
      // 1. Load the service account JSON from assets
      final String response =
          await rootBundle.loadString('assets/service_account.json');
      final Map<String, dynamic> serviceAccountJson = json.decode(response);
      
      _projectId = serviceAccountJson['project_id'];

      // 2. Extract credentials
      final ServiceAccountCredentials credentials =
          ServiceAccountCredentials.fromJson(serviceAccountJson);

      // 3. Request token
      final AuthClient client =
          await clientViaServiceAccount(credentials, scopes);
      
      final AccessToken token = client.credentials.accessToken;
      client.close();

      return token.data;
    } catch (e) {
      print("Error generating FCM Access Token: $e");
      print("PLEASE MAKE SURE YOU HAVE REPLACED assets/service_account.json WITH YOUR REAL JSON FILE");
      return null;
    }
  }
}
