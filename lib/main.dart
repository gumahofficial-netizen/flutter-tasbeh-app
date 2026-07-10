import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/tasbeh_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const TasbehApp());
}

class TasbehApp extends StatelessWidget {
  const TasbehApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TasbehProvider()),
      ],
      child: MaterialApp(
        title: 'Tasbeh',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}