class LoginModel {

  final String message;
  final String? token;

  LoginModel({
    required this.message,
    this.token,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      message: json["message"],
      token: json["token"],
    );
  }

}

// This model simply takes the API response (message + token).
// and converts it into a Dart object you can use in the app.