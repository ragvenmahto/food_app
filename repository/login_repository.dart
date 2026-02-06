import 'dart:convert';
import '../models/login_model.dart';
import '../services/api_service.dart';


// This repository sends email & password to the API,
// gets the response, and returns a LoginModel if successful -> mess & token
// — otherwise throws an error.

// deep Explanation in login_controller.dart

class LoginRepository {
  Future <LoginModel> login(String email, String password) async {

    // Call the API service -> to perform login
    final response = await ApiService.post(
      endpoint: "login",
      data: {

        "email": email,
        "password": password,

      },

    );

    final body = jsonDecode(response.body);

    if (response.statusCode == 200) {

      // On success, convert JSON(email&pass) to LoginModel(mess&token) and return it
      //                  step 1 -> step 2 ->
      return LoginModel.fromJson(body);
    }
    else {
      throw body["message"] ?? "Login failed";
    }

  }
}

// | Code Part    | Meaning                        |
// | ------------ | ------------------------------ |
// | Call API     | `ApiService.post()`            |
// | Convert JSON | `jsonDecode()`                 |
// | On success   | return `LoginModel.fromJson()` |
// | On error     | `throw` error message          |