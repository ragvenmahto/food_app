import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'burger_screen.dart';

class WavesOfFoodScreen extends StatelessWidget {
  const WavesOfFoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 🥙 Image at Top Center
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 120),
              child: Image.asset(
                'images/g10.png',
                width: 200,
              ),
            ),
          ),

          // ✨ Center Title + Subtitle
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Waves Of Food",
                  style: GoogleFonts.yeonSung(
                    fontSize: 42,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Deliver Favorite Food",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // 👉 BUTTON NEAR BOTTOM
          Positioned(
            bottom: 100, // adjust spacing here
            left: 0,
            right: 0,
            child: Center(
              child: InkWell(
                onTap: () {
                  Get.to(() => BurgerScreen());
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

          // 🍃 Designed by Ragven Mahto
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