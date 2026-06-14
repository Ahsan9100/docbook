import 'package:doc_bookr/controller/Signup_Controller.dart';
import 'package:doc_bookr/screen/AppTheme/AppTheme.dart';
import 'package:doc_bookr/screen/signup_login/signin_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  var height, width;

  List<String> list = [
    "Select Category",
    "Pediatrician",
    "Psychiatrist",
    "Cardiologist",
    "Dermatologist",
    "Endocrinologist",
    "Gynecologist",
    "Neurologist",
    "Radiologist",
    "Gastroenterologist",
    "Nephrologist",
    "Oncologist",
    "Ophthalmologist",
    "Otolaryngologist",
    "Pulmonologist",
  ];

  @override
  void initState() {
    Get.put(SignupController());
    SignupController.to.dropdown = "Select Category";
    SignupController.to.update();
    super.initState();
  }

  InputDecoration _fieldDecoration(String hint, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
      prefixIcon: Icon(icon, color: const Color(0xff0EBE7F), size: 20),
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
        borderSide: const BorderSide(color: Color(0xff0EBE7F), width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
    );
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: GetBuilder<SignupController>(builder: (obj) {
          return Container(
            color: const Color(0xFFF7F9FC),
            child: ListView(
              children: [
                // ── Gradient header ──
                Container(
                  width: width,
                  padding: EdgeInsets.symmetric(vertical: height * 0.03),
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
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(width * 0.04),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.person_add_rounded,
                          color: Colors.white,
                          size: width * 0.1,
                        ),
                      ),
                      SizedBox(height: height * 0.012),
                      Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: width * 0.07,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: height * 0.005),
                      Text(
                        "Join DOCBOOK today",
                        style: TextStyle(
                          fontSize: width * 0.035,
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.025),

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
                                EdgeInsets.symmetric(vertical: height * 0.018),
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
                                    height: height * 0.08),
                                SizedBox(height: height * 0.006),
                                Text(
                                  "Doctor",
                                  style: TextStyle(
                                    fontSize: width * 0.038,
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
                                EdgeInsets.symmetric(vertical: height * 0.018),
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
                                    height: height * 0.08),
                                SizedBox(height: height * 0.006),
                                Text(
                                  "Patient",
                                  style: TextStyle(
                                    fontSize: width * 0.038,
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

                SizedBox(height: height * 0.02),

                // ── Common fields ──
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: TextFormField(
                    controller: obj.name,
                    decoration: _fieldDecoration("Full Name", Icons.person_outline),
                  ),
                ),
                SizedBox(height: height * 0.015),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: TextFormField(
                    controller: obj.phonenumber,
                    keyboardType: TextInputType.phone,
                    decoration: _fieldDecoration("Phone Number", Icons.phone_outlined),
                  ),
                ),
                SizedBox(height: height * 0.015),

                // ── Doctor-only fields ──
                if (obj.index == 0) ...[
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: TextFormField(
                      controller: obj.address,
                      decoration: _fieldDecoration("Location / Address", Icons.location_on_outlined),
                    ),
                  ),
                  SizedBox(height: height * 0.015),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: TextFormField(
                      controller: obj.bio,
                      decoration: _fieldDecoration("Bio", Icons.info_outline),
                    ),
                  ),
                  SizedBox(height: height * 0.015),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: TextFormField(
                      controller: obj.fee,
                      keyboardType: TextInputType.number,
                      decoration: _fieldDecoration("Consultation Fee (PKR)", Icons.monetization_on_outlined),
                    ),
                  ),
                  SizedBox(height: height * 0.015),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: TextFormField(
                      controller: obj.about,
                      minLines: 1,
                      maxLines: 3,
                      decoration: _fieldDecoration("About (brief description)", Icons.article_outlined),
                    ),
                  ),
                  SizedBox(height: height * 0.015),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: TextFormField(
                      controller: obj.experience,
                      decoration: _fieldDecoration("Experience (in years)", Icons.workspace_premium_outlined),
                    ),
                  ),
                  SizedBox(height: height * 0.015),

                  // Category dropdown
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: obj.dropdown,
                          isExpanded: true,
                          icon: const Icon(Icons.keyboard_arrow_down_rounded,
                              color: Color(0xff0EBE7F)),
                          items: list.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value,
                                  style:
                                      TextStyle(fontSize: width * 0.038)),
                            );
                          }).toList(),
                          onChanged: (value) => obj.dropdownupdate(value!),
                          style: TextStyle(
                              fontSize: width * 0.038, color: Colors.black87),
                          dropdownColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.015),

                  // ── Time picker ──
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Text(
                      "Available Time",
                      style: TextStyle(
                        fontSize: width * 0.038,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              TimeOfDay? selectedTime = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.now(),
                              );
                              if (selectedTime != null) {
                                obj.startTime =
                                    " ${roundToNearestHalfHour(selectedTime).format(context)}";
                                obj.update();
                              }
                            },
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: height * 0.018),
                              decoration: BoxDecoration(
                                color: obj.startTime != null
                                    ? const Color(0xff0EBE7F).withOpacity(0.1)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: obj.startTime != null
                                      ? const Color(0xff0EBE7F)
                                      : Colors.grey.shade200,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.access_time_rounded,
                                      color: const Color(0xff0EBE7F),
                                      size: width * 0.05),
                                  SizedBox(width: width * 0.02),
                                  Text(
                                    obj.startTime ?? "Start Time",
                                    style: TextStyle(
                                      color: obj.startTime != null
                                          ? const Color(0xff0EBE7F)
                                          : Colors.grey.shade500,
                                      fontWeight: FontWeight.w600,
                                      fontSize: width * 0.035,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: width * 0.04),
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              TimeOfDay? selectedTime = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.now(),
                              );
                              if (selectedTime != null) {
                                obj.endTime =
                                    "${roundToNearestHalfHour(selectedTime).format(context)}";
                                obj.update();
                              }
                            },
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: height * 0.018),
                              decoration: BoxDecoration(
                                color: obj.endTime != null
                                    ? const Color(0xff0EBE7F).withOpacity(0.1)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: obj.endTime != null
                                      ? const Color(0xff0EBE7F)
                                      : Colors.grey.shade200,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.access_time_rounded,
                                      color: const Color(0xff0EBE7F),
                                      size: width * 0.05),
                                  SizedBox(width: width * 0.02),
                                  Text(
                                    obj.endTime ?? "End Time",
                                    style: TextStyle(
                                      color: obj.endTime != null
                                          ? const Color(0xff0EBE7F)
                                          : Colors.grey.shade500,
                                      fontWeight: FontWeight.w600,
                                      fontSize: width * 0.035,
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
                  SizedBox(height: height * 0.015),

                  // ── Appointment duration ──
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Text(
                      "Appointment Duration",
                      style: TextStyle(
                        fontSize: width * 0.038,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Row(
                      children: List.generate(obj.time.length, (i) {
                        final selected = obj.duration == i;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                                right: i < obj.time.length - 1 ? width * 0.03 : 0),
                            child: InkWell(
                              onTap: () => obj.updateduration(i),
                              borderRadius: BorderRadius.circular(12),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: EdgeInsets.symmetric(
                                    vertical: height * 0.014),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? const Color(0xff0EBE7F)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: selected
                                        ? const Color(0xff0EBE7F)
                                        : Colors.grey.shade200,
                                  ),
                                  boxShadow: selected
                                      ? [
                                          BoxShadow(
                                            color: const Color(0xff0EBE7F)
                                                .withOpacity(0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 3),
                                          )
                                        ]
                                      : [],
                                ),
                                child: Center(
                                  child: Text(
                                    "${obj.time[i]} min",
                                    style: TextStyle(
                                      fontSize: width * 0.033,
                                      fontWeight: FontWeight.w700,
                                      color: selected
                                          ? Colors.white
                                          : Colors.grey.shade600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(height: height * 0.015),
                ],

                // ── Email ──
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: TextFormField(
                    controller: obj.email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: _fieldDecoration("Email Address", Icons.email_outlined),
                  ),
                ),
                SizedBox(height: height * 0.015),

                // ── Password ──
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
                      hintStyle:
                          TextStyle(color: Colors.grey.shade400, fontSize: 14),
                      prefixIcon: const Icon(Icons.lock_outline,
                          color: Color(0xff0EBE7F), size: 20),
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
                          size: 20,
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
                SizedBox(height: height * 0.025),

                // ── Sign Up button ──
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: InkWell(
                    onTap: () {
                      obj.index == 0
                          ? obj.register(context)
                          : obj.register1(context);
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
                          "Create Account",
                          style: TextStyle(
                            fontSize: width * 0.047,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: height * 0.02),

                // ── Login link ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(
                        fontSize: width * 0.038,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SigninScreen(),
                            ));
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontSize: width * 0.04,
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
          );
        }),
      ),
    );
  }
}

TimeOfDay roundToNearestHalfHour(TimeOfDay timeOfDay) {
  int roundedHour = timeOfDay.hour;
  int roundedMinute = (timeOfDay.minute / 30).round() * 30;

  if (roundedMinute == 60) {
    roundedMinute = 0;
    roundedHour++;
  }

  return TimeOfDay(hour: roundedHour, minute: roundedMinute);
}
