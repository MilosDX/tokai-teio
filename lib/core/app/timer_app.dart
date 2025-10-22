import 'package:flutter/material.dart';
import 'package:javerage_timer/core/theme/app_theme.dart';
import 'package:javerage_timer/features/timer/presentation/screens/timer_screen.dart';

/// The root widget of the application.
///
/// It sets up the [MaterialApp] with the defined theme, title,
/// and home screen.
class TimerApp extends StatelessWidget {
  const TimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Timer',
      theme: AppTheme().getTheme(),
      home: const TimerScreen(),
    );
  }
}
