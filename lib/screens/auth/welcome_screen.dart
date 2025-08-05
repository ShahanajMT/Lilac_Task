import 'package:flutter/material.dart';
import 'package:myworks/widgets/auth/social_buttons.dart';
import '../../app/routes.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_background.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text(
                'Connect. Meet. Love.',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Text(
                'With FliQ Dating',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 50),
              SocialLoginButton(
                onPressed: () {},
                iconPath: 'assets/images/google_logo.png',
                label: 'Sign in with Google',
                color: Colors.white,
                textColor: Colors.black,
              ),
              const SizedBox(height: 10),
              SocialLoginButton(
                onPressed: () {},
                iconPath: 'assets/images/facebook_logo.png',
                label: 'Sign in with Facebook',
                color: Colors.blue[700]!,
                textColor: Colors.white,
              ),
              const SizedBox(height: 10),
              SocialLoginButton(
                onPressed: () {
                  Navigator.pushNamed(context, Routes.phoneLogin);
                },
                icon: Icons.phone,
                label: 'Sign in with phone number',
                color: Colors.pink,
                textColor: Colors.white,
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}