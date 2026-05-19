import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Text('Welcome back',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: Colors.white)),
              const SizedBox(height: 8),
              Text('Sign in to continue your journey.',
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      color: AppColors.textDarkSecondary,
                      fontSize: 16)),
              const SizedBox(height: 40),
              TextField(
                decoration: const InputDecoration(
                    hintText: 'Email', prefixIcon: Icon(Icons.email_outlined)),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: const InputDecoration(
                    hintText: 'Password',
                    prefixIcon: Icon(Icons.lock_outline_rounded)),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  // DECISION: Mock auth — no backend yet
                  onPressed: () => context.go(AppRoutes.home),
                  child: const Text('Sign In'),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? ",
                      style: TextStyle(
                          fontFamily: AppFonts.body,
                          color: AppColors.textDarkSecondary)),
                  GestureDetector(
                    onTap: () => context.go(AppRoutes.signup),
                    child: Text('Sign Up',
                        style: TextStyle(
                            fontFamily: AppFonts.body,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
