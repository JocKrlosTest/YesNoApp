import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';
import 'package:yes_no_app/presentation/providers/chatt_provider.dart';
import 'package:yes_no_app/presentation/screens/chat/chat_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ChattProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: ' Yes or No',
        theme: AppTheme(selectedThemeIndex: 2).theme(),
        home: const ChatScreen(),
      ),
    );
  }
}
