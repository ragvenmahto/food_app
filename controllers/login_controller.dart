import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../repository/login_repository.dart';
import '../models/login_model.dart';
import '../view/home_page.dart';

class LoginController extends GetxController {
  final LoginRepository repository = LoginRepository();
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  var email = "".obs;
  var password = "".obs;
  var isLoading = false.obs;
  var token = "".obs;

  Future<void> loginUser() async {
    try {
      isLoading(true);

      LoginModel data = await repository.login(
        email.value,
        password.value,
      );

      token.value = data.token ?? "";

      // Save token permanently
      await storage.write(key: "token", value: token.value);

      if (kDebugMode) {
        print("🔥 User Token Saved: ${token.value}");
      }

      //try, display token
      Get.snackbar( "Success", "Login successful!\nToken: ${data.token}", snackPosition: SnackPosition.BOTTOM, );

      // Get.snackbar(
      //   "Success",
      //   "Login Successful!",
      //   snackPosition: SnackPosition.BOTTOM,
      // );

      // 👉 Navigate to HomeScreen
      Get.off(() => HomeScreen());

    } catch (e) {
      Get.snackbar("Error", e.toString(),
          snackPosition: SnackPosition.BOTTOM, colorText: Colors.red);
    } finally {
      isLoading(false);
    }
  }
}
