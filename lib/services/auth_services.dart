import 'package:japx/japx.dart';
import 'package:myworks/models/auth/auth_resp.dart';
import 'package:myworks/services/api_services.dart';

class AuthService {
  static Future<AuthResponse?> requestOtp(String phone) async {
    final response = await ApiService.post(
      '/auth/registration-otp-codes/actions/phone/send-otp',
      {
        "data": {
          "type": "registration_otp_codes",
          "attributes": {"phone": phone}
        }
      },
    );

    if (response.error != null) throw Exception(response.error);
    return null;
  }

  static Future<AuthResponse> verifyOtp(
    String phone,
    String otp,
    Map<String, dynamic> deviceMeta,
  ) async {
    final response = await ApiService.post(
      '/auth/registration-otp-codes/actions/phone/verify-otp',
      {
        "data": {
          "type": "registration_otp_codes",
          "attributes": {
            "phone": phone,
            "otp": otp,
            "device_meta": deviceMeta,
          }
        }
      },
    );

    if (response.error != null) throw Exception(response.error);
    
    final parsed = Japx.decode(response.data!);
    final attributes = parsed['data']['attributes'] as Map<String, dynamic>;
    final authStatus = attributes['auth_status'] as Map<String, dynamic>;
    
    return AuthResponse(
      accessToken: authStatus['access_token'],
      userId: int.parse(parsed['data']['id'].toString()),
    );
  }
}