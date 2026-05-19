import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go(AppRoutes.login),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Create account',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Colors.white)),
              const SizedBox(height: 8),
              Text('Start your AI coaching journey today.',
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      color: AppColors.textDarkSecondary,
                      fontSize: 15)),
              const SizedBox(height: 36),
              const TextField(
                  decoration: InputDecoration(hintText: 'Full name')),
              const SizedBox(height: 16),
              const TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(hintText: 'Email')),
              const SizedBox(height: 16),
              const TextField(
                  obscureText: true,
                  decoration: InputDecoration(hintText: 'Password')),
              const SizedBox(height: 16),
              const TextField(
                  obscureText: true,
                  decoration: InputDecoration(hintText: 'Confirm password')),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.go(AppRoutes.home),
                  child: const Text('Create Account'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
