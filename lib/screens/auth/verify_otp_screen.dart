// import 'package:flutter/material.dart';
// import 'package:myworks/services/api_services.dart';
// import 'package:myworks/services/auth_services.dart';
// import '../../services/device_service.dart';
// import '../../config/constants.dart';
// import '../../app/routes.dart';

// class VerifyOtpScreen extends StatefulWidget {
//   const VerifyOtpScreen({super.key});

//   @override
//   _VerifyOtpScreenState createState() => _VerifyOtpScreenState();
// }

// class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
//   final _otpController = TextEditingController(text: AppConstants.testOtp);
//   bool _isLoading = false;
//   late String _phone;

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _phone = ModalRoute.of(context)!.settings.arguments as String;
//   }

//   void _verifyOtp() async {
//     setState(() => _isLoading = true);
    
//     try {
//       final authResponse = await AuthService.verifyOtp(
//         _phone,
//         _otpController.text,
//         getDeviceMeta(),
//       );
      
//       ApiService.authToken = authResponse.accessToken;
//       Navigator.pushNamed(context, Routes.chatList);
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Verification failed: ${e.toString()}')),
//       );
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Verify OTP')),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('Enter OTP sent to $_phone'),
//             const SizedBox(height: 20),
//             TextField(
//               controller: _otpController,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(
//                 labelText: 'OTP',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _isLoading ? null : _verifyOtp,
//               child: _isLoading
//                   ? const CircularProgressIndicator()
//                   : const Text('Verify'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:myworks/services/auth_services.dart';

import '../../services/device_service.dart';
import '../../app/routes.dart';
import '../../config/constants.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  _VerifyOtpScreenState createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final List<TextEditingController> _otpControllers = 
      List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _otpFocusNodes = List.generate(6, (index) => FocusNode());
  bool _isLoading = false;
  late String _phone;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _phone = ModalRoute.of(context)!.settings.arguments as String;
  }

  void _verifyOtp() async {
    setState(() => _isLoading = true);
    
    final otp = _otpControllers.map((c) => c.text).join();
    
    try {
      final authResponse = await AuthService.verifyOtp(
        _phone,
        otp,
        getDeviceMeta(),
      );
      
      Navigator.pushReplacementNamed(context, Routes.chatList);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Verification failed: ${e.toString()}')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _fieldFocusChange(
      BuildContext context, FocusNode current, FocusNode next) {
    current.unfocus();
    FocusScope.of(context).requestFocus(next);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter your verification code',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text('Sent to $_phone'),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                return Container(
                  width: 40,
                  height: 40,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  child: TextField(
                    controller: _otpControllers[index],
                    focusNode: _otpFocusNodes[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    decoration: const InputDecoration(
                      counterText: '',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      if (value.length == 1 && index < 5) {
                        _fieldFocusChange(
                          context, 
                          _otpFocusNodes[index], 
                          _otpFocusNodes[index + 1]
                        );
                      } else if (value.isEmpty && index > 0) {
                        _fieldFocusChange(
                          context, 
                          _otpFocusNodes[index], 
                          _otpFocusNodes[index - 1]
                        );
                      }
                    },
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            const Text('Didn\'t get anything? No worries, let\'s try again.'),
            TextButton(
              onPressed: () => AuthService.requestOtp(_phone),
              child: const Text(
                'Resend',
                style: TextStyle(color: Colors.pink),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _verifyOtp,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Verify'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}