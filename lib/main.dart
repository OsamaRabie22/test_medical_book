import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test3/providers/api_doctor_provider.dart';
import 'package:test3/providers/patient_provider.dart';
import 'package:test3/states/appointment_state.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_colors.dart';
import 'core/constants/app_styles.dart';
import 'screens/intro/welcome_screen.dart';
import 'screens/home/home_page.dart'; // ✅ استيراد HomePage
import 'screens/auth/login_page.dart'; // ✅ استيراد LoginPage
import 'screens/auth/signup_page.dart'; // ✅ استيراد SignupPage

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DoctorsProvider()),
        ChangeNotifierProvider(create: (_) => PatientProvider()),
        ChangeNotifierProvider(create: (_) => ApiDoctorProvider())
      ],
      child: Builder(
        builder: (context) {
          return GetMaterialApp(
            title: 'Medical Book',
            theme: ThemeData(
              colorScheme: const ColorScheme.light(
                primary: AppColors.primary,
                secondary: AppColors.primaryLight,
                background: AppColors.scaffoldBackground,
              ),
              scaffoldBackgroundColor: AppColors.scaffoldBackground,
              useMaterial3: true,
              fontFamily: 'Inter',
              textTheme: const TextTheme(
                displayLarge: AppTextStyles.headlineLarge,
                displayMedium: AppTextStyles.headlineMedium,
                displaySmall: AppTextStyles.headlineSmall,
                bodyLarge: AppTextStyles.bodyLarge,
                bodyMedium: AppTextStyles.bodyMedium,
                bodySmall: AppTextStyles.bodySmall,
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  textStyle: AppTextStyles.buttonMedium,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
              ),
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.greyLight),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
            // ✅ تعريف routes
            getPages: [
              GetPage(name: '/welcome', page: () => const WelcomeScreen()),
              GetPage(name: '/login', page: () => const LoginPage()),
              GetPage(name: '/signup', page: () => const SignupPage()),
              GetPage(name: '/', page: () => const HomePage()),
            ],
            initialRoute: '/',
            debugShowCheckedModeBanner: false,
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaleFactor: 1.0,
                ),
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}