import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../core/services/auth_service.dart';
import '../screens/home/home_screen.dart';
import '../screens/lab2/lab2_screen.dart';
import '../screens/lab2/task1/lab2_task1_screen.dart';
import '../screens/lab2/task2/lab2_task2_screen.dart';
import '../screens/lab3/lab3_screen.dart';
import '../screens/lab4/lab4_screen.dart';
import '../screens/lab4/registration/registration_screen.dart';
import '../screens/lab4/registration/login_screen.dart';
import '../screens/lab4/results/results_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String lab2 = '/lab2';
  static const String lab2Task1 = '/lab2/task1';
  static const String lab2Task2 = '/lab2/task2';
  static const String lab3 = '/lab3';
  static const String lab4 = '/lab4';
  static const String lab4Registration = '/lab4/registration';
  static const String lab4Login = '/lab4/login';
  static const String lab4Results = '/lab4/results';

  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: home,
      page: () => const HomeScreen(),
    ),
    GetPage<dynamic>(
      name: lab2,
      page: () => const Lab2Screen(),
    ),
    GetPage<dynamic>(
      name: lab2Task1,
      page: () => const Lab2Task1Screen(),
    ),
    GetPage<dynamic>(
      name: lab2Task2,
      page: () => const Lab2Task2Screen(),
    ),
    GetPage<dynamic>(
      name: lab3,
      page: () => const Lab3Screen(),
      middlewares: <GetMiddleware>[AuthGuard()],
    ),
    GetPage<dynamic>(
      name: lab4,
      page: () => const Lab4Screen(),
    ),
    GetPage<dynamic>(
      name: lab4Registration,
      page: () => const RegistrationScreen(),
    ),
    GetPage<dynamic>(
      name: lab4Login,
      page: () => const LoginScreen(),
    ),
    GetPage<dynamic>(
      name: lab4Results,
      page: () => const ResultsScreen(),
      middlewares: <GetMiddleware>[AuthGuard()],
    ),
  ];
}

class AuthGuard extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final AuthService auth = Get.find<AuthService>();
    if (auth.currentUser.value == null) {
      return const RouteSettings(name: AppRoutes.lab4Registration);
    }
    return null;
  }
}
