// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:japx/japx.dart';
// import '../config/constants.dart';
// import '../models/api_response.dart';

// class ApiService {
//   static String? authToken;

//   static Future<ApiResponse<Map<String, dynamic>>> _handleRequest(
//     Future<http.Response> request,
//   ) async {
//     try {
//       final response = await request;
//       if (response.statusCode == 200) {
//         return ApiResponse(data: json.decode(response.body));
//       } else {
//         return ApiResponse(error: 'Request failed: ${response.statusCode}');
//       }
//     } catch (e) {
//       return ApiResponse(error: 'Network error: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<Map<String, dynamic>>> post(
//     String endpoint,
//     Map<String, dynamic> body, {
//     bool requiresAuth = false,
//   }) async {
//     final headers = {
//       'Content-Type': 'application/vnd.api+json',
//       if (requiresAuth && authToken != null) 'Authorization': 'Bearer $authToken',
//     };

//     return _handleRequest(
//       http.post(
//         Uri.parse('${AppConstants.baseUrl}$endpoint'),
//         headers: headers,
//         body: jsonEncode(body),
//       ),
//     );
//   }

//   static Future<ApiResponse<Map<String, dynamic>>> get(
//     String endpoint, {
//     bool requiresAuth = false,
//   }) async {
//     final headers = {
//       'Content-Type': 'application/vnd.api+json',
//       if (requiresAuth && authToken != null) 'Authorization': 'Bearer $authToken',
//     };

//     return _handleRequest(
//       http.get(
//         Uri.parse('${AppConstants.baseUrl}$endpoint'),
//         headers: headers,
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:japx/japx.dart';
import '../config/constants.dart';
import '../models/api_response.dart';

class ApiService {
  static String? authToken;

  static Future<ApiResponse<Map<String, dynamic>>> _handleRequest(
    Future<http.Response> request,
  ) async {
    try {
      final response = await request;
      if (response.statusCode == 200) {
        return ApiResponse(data: json.decode(response.body));
      } else {
        return ApiResponse(error: 'Request failed: ${response.statusCode}');
      }
    } catch (e) {
      return ApiResponse(error: 'Network error: ${e.toString()}');
    }
  }

  static Future<ApiResponse<Map<String, dynamic>>> post(
    String endpoint,
    Map<String, dynamic> body, {
    bool requiresAuth = false,
  }) async {
    final fullUrl = '${AppConstants.baseUrl}${AppConstants.apiVersion}$endpoint';
    
    final headers = {
      'Content-Type': 'application/vnd.api+json',
      if (requiresAuth && authToken != null) 'Authorization': 'Bearer $authToken',
    };

    print('POST Request to: $fullUrl');  // Debugging
    print('Headers: $headers');           // Debugging
    print('Body: $body');                 // Debugging

    return _handleRequest(
      http.post(
        Uri.parse(fullUrl),
        headers: headers,
        body: jsonEncode(body),
      ),
    );
  }

  static Future<ApiResponse<Map<String, dynamic>>> get(
    String endpoint, {
    bool requiresAuth = false,
  }) async {
    final fullUrl = '${AppConstants.baseUrl}${AppConstants.apiVersion}$endpoint';
    
    final headers = {
      'Content-Type': 'application/vnd.api+json',
      if (requiresAuth && authToken != null) 'Authorization': 'Bearer $authToken',
    };

    print('GET Request to: $fullUrl');   // Debugging
    print('Headers: $headers');           // Debugging

    return _handleRequest(
      http.get(
        Uri.parse(fullUrl),
        headers: headers,
      ),
    );
  }
}