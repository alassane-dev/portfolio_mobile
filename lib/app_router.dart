import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/projets_screen.dart';
import 'screens/mentions_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/video_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (ctx, state) => const HomeScreen()),
      GoRoute(path: '/projets', builder: (ctx, state) => const ProjetsScreen()),
      GoRoute(path: '/mentions', builder: (ctx, state) => const MentionsScreen()),
      GoRoute(path: '/contact', builder: (ctx, state) => const ContactScreen()),
      GoRoute(path: '/video', builder: (ctx, state) =>  VideoScreen()),
    ],
  );
}