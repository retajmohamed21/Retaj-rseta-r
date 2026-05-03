import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../views/home/home_screen.dart';
import '../views/doctor/top_doctor_screen.dart';
import '../views/profile/profile_screen.dart';
import '../widgets/common/main_shell.dart';

class AppRouter {
  static const String home = '/';
  static const String topDoctor = '/top-doctor';
  static const String profile = '/profile';
  static const String doctorDetail = '/doctor/:id';

  static final GoRouter router = GoRouter(
    initialLocation: home,
    routes: [
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: home,
            name: 'home',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomeScreen(),
            ),
          ),
          GoRoute(
            path: topDoctor,
            name: 'topDoctor',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: TopDoctorScreen(),
            ),
          ),
          GoRoute(
            path: profile,
            name: 'profile',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfileScreen(),
            ),
          ),
        ],
      ),
    ],
  );
}
