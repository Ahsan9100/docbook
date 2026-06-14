import 'package:doc_bookr/controller/Login_Controller.dart';
import 'package:doc_bookr/screen/Admin/Admin_Signup_Login/admin_signin.dart';
import 'package:doc_bookr/screen/signup_login/signup_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  var height, width;

  @override
  void initState() {
    Get.put(LoginController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: GetBuilder<LoginController>(builder: (obj) {
          return Container(
            color: const Color(0xFFF7F9FC),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // ── Top gradient header ──
                  Container(
                    height: height * 0.28,
                    width: width,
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
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Admin button top-right
                        Positioned(
                          top: 12,
                          right: 16,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const AdminSignIn(),
                                  ));
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.5)),
                              ),
                              child: Text(
                                "Admin",
                                style: TextStyle(
                                  fontSize: width * 0.033,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Centered title
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.all(width * 0.04),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.medical_services_rounded,
                                  color: Colors.white,
                                  size: width * 0.12,
                                ),
                              ),
                              SizedBox(height: height * 0.015),
                              Text(
                                "Welcome Back!",
                                style: TextStyle(
                                  fontSize: width * 0.07,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              SizedBox(height: height * 0.005),
                              Text(
                                "Login to your DOCBOOK account",
                                style: TextStyle(
                                  fontSize: width * 0.035,
                                  color: Colors.white.withOpacity(0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.03),

                  // ── Role selector ──
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Row(
                      children: [
                        // Doctor Card
                        Expanded(
                          child: InkWell(
                            onTap: () => obj.updateindex(0),
                            borderRadius: BorderRadius.circular(16),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              padding:
                                  EdgeInsets.symmetric(vertical: height * 0.02),
                              decoration: BoxDecoration(
                                color: obj.index == 0
                                    ? const Color(0xff0EBE7F).withOpacity(0.1)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: obj.index == 0
                                      ? const Color(0xff0EBE7F)
                                      : Colors.grey.shade200,
                                  width: obj.index == 0 ? 2 : 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  )
                                ],
                              ),
                              child: Column(
                                children: [
                                  Image.asset("images/image5.png",
                                      height: height * 0.09),
                                  SizedBox(height: height * 0.008),
                                  Text(
                                    "Doctor",
                                    style: TextStyle(
                                      fontSize: width * 0.04,
                                      fontWeight: FontWeight.w700,
                                      color: obj.index == 0
                                          ? const Color(0xff0EBE7F)
                                          : Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: width * 0.05),
                        // Patient Card
                        Expanded(
                          child: InkWell(
                            onTap: () => obj.updateindex(1),
                            borderRadius: BorderRadius.circular(16),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              padding:
                                  EdgeInsets.symmetric(vertical: height * 0.02),
                              decoration: BoxDecoration(
                                color: obj.index == 1
                                    ? const Color(0xff0EBE7F).withOpacity(0.1)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: obj.index == 1
                                      ? const Color(0xff0EBE7F)
                                      : Colors.grey.shade200,
                                  width: obj.index == 1 ? 2 : 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  )
                                ],
                              ),
                              child: Column(
                                children: [
                                  Image.asset("images/image4.png",
                                      height: height * 0.09),
                                  SizedBox(height: height * 0.008),
                                  Text(
                                    "Patient",
                                    style: TextStyle(
                                      fontSize: width * 0.04,
                                      fontWeight: FontWeight.w700,
                                      color: obj.index == 1
                                          ? const Color(0xff0EBE7F)
                                          : Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.025),

                  // ── Email field ──
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: TextFormField(
                      controller: obj.email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Email Address",
                        prefixIcon: const Icon(Icons.email_outlined,
                            color: Color(0xff0EBE7F)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                              color: Color(0xff0EBE7F), width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 16),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.018),

                  // ── Password field ──
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: TextFormField(
                      obscureText: obj.passToggle,
                      controller: obj.password,
                      obscuringCharacter: "●",
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Password",
                        prefixIcon: const Icon(Icons.lock_outline,
                            color: Color(0xff0EBE7F)),
                        suffixIcon: InkWell(
                          onTap: () {
                            obj.passToggle = !obj.passToggle;
                            obj.update();
                          },
                          child: Icon(
                            obj.passToggle
                                ? CupertinoIcons.eye_slash_fill
                                : CupertinoIcons.eye_fill,
                            color: Colors.grey,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                              color: Color(0xff0EBE7F), width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 16),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.012),

                  // ── Forgot Password ──
                  Padding(
                    padding: EdgeInsets.only(right: width * 0.05),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontSize: width * 0.037,
                          color: const Color(0xff0EBE7F),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.025),

                  // ── Login Button ──
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: InkWell(
                      onTap: () {
                        obj.index == 0
                            ? obj.signInWithEmailAndPassword(context)
                            : obj.signInWithEmailAndPassword1(context);
                      },
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        height: height * 0.07,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xff0EBE4f),
                              Color(0xff0EBE7F),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xff0EBE7F).withOpacity(0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            "Login",
                            style: TextStyle(
                              fontSize: width * 0.05,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.03),

                  // ── Sign Up link ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignupScreen(),
                              ));
                        },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            fontSize: width * 0.042,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xff0EBE7F),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: height * 0.03),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
