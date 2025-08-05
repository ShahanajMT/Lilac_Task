// import 'package:flutter/material.dart';
// import '../screens/auth/phone_login_screen.dart';
// import '../screens/auth/verify_otp_screen.dart';
// import '../screens/chat/chat_list_screen.dart';
// import '../screens/chat/chat_screen.dart';

// class Routes {
//   static const String phoneLogin = '/';
//   static const String verifyOtp = '/verify';
//   static const String chatList = '/chats';
//   static const String chatScreen = '/messages';

//   static Map<String, WidgetBuilder> get routes => {
//         phoneLogin: (context) => const PhoneLoginScreen(),
//         verifyOtp: (context) => const VerifyOtpScreen(),
//         chatList: (context) => const ChatListScreen(),
//         chatScreen: (context) => const ChatScreen(),
//       };
// }

import 'package:flutter/material.dart';
import '../screens/auth/welcome_screen.dart';
import '../screens/auth/phone_login_screen.dart';
import '../screens/auth/verify_otp_screen.dart';
import '../screens/chat/chat_list_screen.dart';
import '../screens/chat/chat_screen.dart';

class Routes {
  static const String welcome = '/';
  static const String phoneLogin = '/phone-login';
  static const String verifyOtp = '/verify-otp';
  static const String chatList = '/chat-list';
  static const String chatScreen = '/chat';

  static Map<String, WidgetBuilder> get routes => {
        welcome: (context) => const WelcomeScreen(),
        phoneLogin: (context) => const PhoneLoginScreen(),
        verifyOtp: (context) => const VerifyOtpScreen(),
        chatList: (context) => const ChatListScreen(),
        chatScreen: (context) => const ChatScreen(),
      };
}