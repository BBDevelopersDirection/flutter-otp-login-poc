import 'package:http/http.dart' as http;

class OTPService {
  static const String authKey = "505551Ac3ckRRz69e23383P1";
  static const String templateId = "69e2355f96239c38ce072892";

  static Future<bool> sendOTP(String phone) async {
    final url =
        "https://control.msg91.com/api/v5/otp?template_id=$templateId&mobile=$phone&authkey=$authKey";

    final response = await http.post(Uri.parse(url));

    return response.statusCode == 200;
  }

  static Future<bool> verifyOTP(String phone, String otp) async {
    final url =
        "https://control.msg91.com/api/v5/otp/verify?otp=$otp&mobile=$phone";

    final response = await http.get(
      Uri.parse(url),
      headers: {"authkey": authKey},
    );

    return response.statusCode == 200;
  }
}