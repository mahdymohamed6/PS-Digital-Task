import 'package:flutter/material.dart';
import 'package:psdigital_task/features/main/presentation/main_screen.dart';

void main() {
  runApp(const PsDigitalAppTask());
}

class PsDigitalAppTask extends StatelessWidget {
  const PsDigitalAppTask({super.key});

  @override
  Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
         theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, 
        appBarTheme:const AppBarTheme(
          backgroundColor: Colors.white, 
          // elevation: 0, 
       
        ),
      ),
        title: 'PS Digital Task',
        home: const MainScreen()
      );
  }
}  