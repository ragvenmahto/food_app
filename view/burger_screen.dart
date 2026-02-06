import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_screen.dart';
class BurgerScreen extends StatelessWidget {
  const BurgerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 🍔 Top Image
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 120),
              child: Image.asset(
                'images/g10_2.png',
                width: 300,
              ),
            ),
          ),

          // ✨ Center Text
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 90),

                Text(
                  "Enjoy Restaurant Quality",
                  style: GoogleFonts.yeonSung(
                    color: Colors.green,
                    fontSize: 21,
                  ),
                ),
                Text(
                  "Meals",
                  style: GoogleFonts.yeonSung(
                    color: Colors.green,
                    fontSize: 21,
                  ),
                ),
                Text(
                  "at Home",
                  style: GoogleFonts.yeonSung(
                    color: Colors.green,
                    fontSize: 21,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 100, // adjust spacing here
            left: 0,
            right: 0,
            child: Center(
              child: InkWell(
                onTap: () {
                  Get.to(() => LoginScreen());
                },

                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 160,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      "Next",
                      style: GoogleFonts.yeonSung(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 🌿 Bottom "Designed By"
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  "Designed By",
                  style: GoogleFonts.yeonSung(
                    color: Colors.green,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "Ragven Mahto",
                  style: GoogleFonts.yeonSung(
                    color: Colors.green,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}