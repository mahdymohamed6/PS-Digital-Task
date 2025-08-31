import 'package:flutter/material.dart';
import 'package:psdigital_task/core/constans.dart';
import 'package:psdigital_task/features/menu/presentation/widgets/menu_screen_body.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        // automaticallyImplyLeading: false, // removes back button if any
        title: const Text(
          "Explore Menu",
          style: AppTextStyles.ScreenTitleStyle,
        ),
        centerTitle: false,
        actions: [
        IconButton(
          
  icon: const Icon(
    Icons.search,
    size: 26 
  ),
  onPressed: () {
    debugPrint("Search icon tapped!");
  },
  color: Colors.black, 
  splashRadius: 24, 
),

        ],
      ),
      body: const MenuScreenBody(),);
  }
}
