import 'package:arobix/components/index.dart';
import 'package:arobix/utils/index.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFED134),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: Layout.getHeight(context, 20),
            horizontal: Layout.getWidth(context, 20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ArobixBank',
                style: Styles.logotext,
              ),
              SizedBox(height: Layout.getHeight(context, 20)),
              Padding(
                padding: EdgeInsets.only(
                  right: Layout.getWidth(context, 10),
                ),
                child: Text(
                  'Welcome to the future of Digital Banking',
                  style: Styles.largetText,
                ),
              ),
              SizedBox(height: Layout.getHeight(context, 20)),
              const Text(
                'Experience, the cutting-edge features, top-notch security, and instant access',
              ),
              Expanded(
                child: Image(
                  image: AssetImage('assets/icon1.png'),
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
            vertical: Layout.getHeight(context, 40),
            horizontal: Layout.getWidth(context, 20)),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppButton(
              buttonText: 'Get Started',
              textColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
