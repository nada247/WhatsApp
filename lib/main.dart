import 'package:flutter/material.dart';
import 'package:whatsapp/pages/chat_page.dart';
import 'package:whatsapp/pages/home_page.dart';
import 'package:whatsapp/pages/settings_page.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: AppBarTheme(
            color: Colors.teal[800],
          ),
          bottomSheetTheme: BottomSheetThemeData(
            backgroundColor: Colors.black.withValues(alpha:0),
          )
      ),
      routes: {
        "/":(context) => HomePage(),
        "SettingsPage":(context) =>SettingsPage(),

      },
    );
  }
}