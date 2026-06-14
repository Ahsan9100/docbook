import 'dart:async';

import 'package:doc_bookr/model/Doctor/Doctor_Model.dart';

import 'package:doc_bookr/model/Patient/Patient_Model.dart';

import 'package:doc_bookr/screen/onborading_screen/onborading_screen1.dart';
import 'package:doc_bookr/screen/doctor/Doctor_Home/dcotor_home_navbar.dart';

import 'package:doc_bookr/screen/patient/home/home_navbar_screen.dart';
import 'package:doc_bookr/screen/static_data/staticdata.dart';
import 'package:doc_bookr/services/notification_service.dart';

import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

class MyCustomSplashScreen extends StatefulWidget {
  const MyCustomSplashScreen({super.key});

  @override
  _MyCustomSplashScreenState createState() => _MyCustomSplashScreenState();
}

class _MyCustomSplashScreenState extends State<MyCustomSplashScreen>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _fadeAnimation;
  Animation<Offset>? _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller!, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller!, curve: Curves.easeOutCubic),
    );

    _controller!.forward();

    getDataFromSF();
  }



  Future<bool?> getDataFromSF() async {
    try {
      String? fcmToken = await NotificationService.getToken();
      if (fcmToken != null) {
        StaticData.token = fcmToken;
      }
    } catch (e) {
      print("Error fetching FCM token: $e");
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? v = prefs.getString("patient");
    String? v1 = prefs.getString("doctor");
    print("v:$v");
    print("v1:$v1");
    StaticData.patient = v ?? "";
    StaticData.doctor = v1 ?? "";
    if (v != null && v != "") {
      try {
        await fetchpatientByUUID(v, context);
        return true;
      } catch (e) {
        print("error");
      }
    } else if (v1 != null && v1 != "") {
      try {
        await fetchdoctorByUUID(v1, context);
        return true;
      } catch (e) {
        print("error");
      }
    } else {
      Future.delayed(const Duration(milliseconds: 2000), () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const IntroScreen(),
          ),
          (route) => true,
        );
      });
      return false;
    }

    return null;
  }

  bool isLoggedIn = false;
  Future<void> fetchdoctorByUUID(String uuid, context) async {
    DoctorModel? users;
    print("get data");
    try {
      var snapshot =
          await StaticData.firebase.collection("doctor").doc(uuid).get();
      if (snapshot.exists) {
        print("get data");
        users = DoctorModel.fromMap(snapshot.data()!);
        isLoggedIn = true;
        StaticData.doctor = users.id;
        StaticData.doctorModel = users;

        StaticData.updatetokken(
            StaticData.token, users.id.toString(), "doctor");
        Future.delayed(const Duration(milliseconds: 1000), () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const DoctorHomeNavbar(),
            ),
            (route) => true,
          );
        });

        print("Current user: $users");
      } else {
        print('Document with UUID $uuid does not exist.');
        Future.delayed(const Duration(milliseconds: 1000), () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const IntroScreen(),
            ),
            (route) => true,
          );
        });
      }
    } catch (e) {
      Future.delayed(const Duration(milliseconds: 1000), () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const IntroScreen(),
          ),
          (route) => true,
        );
      });

      print('Error fetching user data: $e');
    }
  }

  Future<void> fetchpatientByUUID(String uuid, context) async {
    PatientModel? users;
    try {
      var snapshot =
          await StaticData.firebase.collection("patient").doc(uuid).get();
      if (snapshot.exists) {
        users = PatientModel.fromMap(snapshot.data()!);
        isLoggedIn = true;
        StaticData.patient = users.id;
        StaticData.patientmodel = users;

        StaticData.updatetokken(
            StaticData.token, users.id.toString(), "patient");
        Future.delayed(const Duration(milliseconds: 2000), () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const HomeNavbarScreen(),
            ),
            (route) => true,
          );
        });

        print("Current user: $users");
      } else {
        print('Document with UUID $uuid does not exist.');
        Future.delayed(const Duration(milliseconds: 1000), () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const IntroScreen(),
            ),
            (route) => true,
          );
        });
      }
    } catch (e) {
      Future.delayed(const Duration(milliseconds: 1000), () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const IntroScreen(),
          ),
          (route) => true,
        );
      });

      print('Error fetching user data: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff0EBE4f),
              Color(0xff0EBE7F),
              Color(0xff00897B),
            ],
          ),
        ),
        child: FadeTransition(
          opacity: _fadeAnimation!,
          child: SlideTransition(
            position: _slideAnimation!,
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(width * 0.06),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 20,
                              spreadRadius: 5,
                            )
                          ],
                        ),
                        child: Icon(
                          Icons.medical_services_rounded,
                          size: width * 0.25,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: height * 0.04),
                      Text(
                        "DOCBOOK",
                        style: TextStyle(
                          fontSize: width * 0.11,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 2.0,
                        ),
                      ),
                      SizedBox(height: height * 0.1),
                      SizedBox(
                        height: width * 0.08,
                        width: width * 0.08,
                        child: const CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          strokeWidth: 3,
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: height * 0.05),
                    child: Text(
                      "Powered by AHSAN",
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withOpacity(0.8),
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PageTransition extends PageRouteBuilder {
  final Widget page;

  PageTransition(this.page)
      : super(
          pageBuilder: (context, animation, anotherAnimation) => page,
          transitionDuration: const Duration(milliseconds: 2000),
          transitionsBuilder: (context, animation, anotherAnimation, child) {
            animation = CurvedAnimation(
              curve: Curves.fastLinearToSlowEaseIn,
              parent: animation,
            );
            return Align(
              alignment: Alignment.bottomCenter,
              child: SizeTransition(
                sizeFactor: animation,
                axisAlignment: 0,
                child: page,
              ),
            );
          },
        );
}
