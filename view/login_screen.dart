import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled1/GetX_Waves_Of_Food/view/sign_up.dart';

import '../controllers/login_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: SizedBox(
              height: MediaQuery.of(context).size.height, // full height
              width: double.infinity,

              child: Stack(
        children: [
          // 🔷 Logo at Top
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 90),
              child: Image.asset(
                'images/g10.png',
                width: 100,
              ),
            ),
          ),

          // 🔷 Main Content (Title + TextFields + Button)
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 200),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // App Name
                  Text(
                    "Waves Of Food",
                    style: GoogleFonts.yeonSung(
                      fontSize: 40,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),

                  const Text(
                    "Deliver Favorite Food",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Login To Your Account",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 🔹 EMAIL FIELD (connected with Controller)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      onChanged: (value) => controller.email.value = value,
                      decoration: InputDecoration(
                        hintText: "Email or Phone Number",
                        filled: true,
                        fillColor: const Color(0xFFF7F7F7), // off-white
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // 🔹 PASSWORD FIELD
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      obscureText: true,
                      onChanged: (value) => controller.password.value = value,
                      decoration: InputDecoration(
                        hintText: "Password",
                        filled: true,
                        fillColor: const Color(0xFFF7F7F7), // off-white
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Text(
                    "Or",
                    style: GoogleFonts.yeonSung(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),

                  Text(
                    "Continue With",
                    style: GoogleFonts.yeonSung(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // 🔹 SOCIAL BUTTONS

                  // 🔹 LOGIN BUTTON
                  Obx(
                        () => controller.isLoading.value
                        ? const CircularProgressIndicator()
                        : ElevatedButton(
                      onPressed: () => controller.loginUser(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 50, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                          child: Text(
                            "Login",
                            style: GoogleFonts.yeonSung(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),

                        ),
                  ),

                  const SizedBox(height: 12),

                  GestureDetector(
                    onTap: () {
                      Get.to(() => SignUpPage());
                    },
                    child: const Text(
                      "Don’t Have Account?",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline, // 🔥 Underline added
                      ),
                    ),
                  ),






                  // const SizedBox(height: 12),
                  // // 🌿 Bottom "Designed By"
                  // Positioned(
                  //   bottom: 40,
                  //   left: 0,
                  //   right: 0,
                  //   child: Column(
                  //     children: [
                  //       Text(
                  //         "Designed By",
                  //         style: GoogleFonts.yeonSung(
                  //           color: Colors.green,
                  //           fontSize: 16,
                  //         ),
                  //       ),
                  //       Text(
                  //         "Ragven Mahto",
                  //         style: GoogleFonts.yeonSung(
                  //           color: Colors.green,
                  //           fontSize: 18,
                  //           fontWeight: FontWeight.bold,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),


                ],
              ),
            ),
          )
        ],
      ),
            ),
          ),
        ),
    );

  }
  // ⭐ Input Decoration Method
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF5F5F5),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  // ⭐ Social Button Widget
  Widget socialButton(String logo, String text, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              blurRadius: 4,
              offset: const Offset(0, 2),
              color: Colors.black12,
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(logo, width: 26),
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ), // ◀️ Row inside Social Button
      ), // ◀️ Container
    ); // ◀️ GestureDetector
  }



}
