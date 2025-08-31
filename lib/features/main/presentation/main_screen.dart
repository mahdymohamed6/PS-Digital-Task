import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:psdigital_task/core/constans.dart';
import 'package:psdigital_task/features/menu/presentation/menu_screen.dart';
import 'package:psdigital_task/features/profile/presentation/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 1; // Start with Menu selected

  final List<Widget> _screens = [
    const Scaffold(body: Center(child: Text('Home'))),
    const MenuScreen(),
    const Scaffold(body: Center(child: Text('Orders'))),
    const ProfileScreen(),
    const Scaffold(body: Center(child: Text('More'))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,

        selectedLabelStyle: const TextStyle(
          color: Color(0xFF2D2A26), 
          fontFamily: 'Texas Chicken Gothic Cnd',
          fontWeight: FontWeight.w600, 
          fontSize: 14,
          height: 16 / 14,
          letterSpacing: 0,
        ),
        unselectedLabelStyle: const TextStyle(
          color: Color(0xFF757575), 
          fontFamily: 'Texas Chicken Gothic Cnd',
          fontWeight: FontWeight.w600,
          fontSize: 14,
          height: 16 / 14,
          letterSpacing: 0,
        ),

        selectedItemColor: const Color(0xFF2D2A26),
        unselectedItemColor: const Color(0xFF757575),

        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 4), 
              child: ImageIcon(
                const AssetImage('assets/images/home.png'),
                size: 24,
                color: _currentIndex == 0
                    ? AppColors.primary
                    : const Color(0xFF757575),
              ),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: ImageIcon(
                const AssetImage('assets/images/menu.png'),
                size: 24,
                color: _currentIndex == 1
                    ? AppColors.primary
                    : const Color(0xFF757575),
              ),
            ),
            label: 'Menu',
          ),

          /// ✅ Center Orders button
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 58,
                    width: 58,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == 2
                          ? AppColors.primary
                          : const Color(0xFFF6B318),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/images/orders.svg',
                        height: 40,
                        width: 40,
                      ),
                    ),
                  ),
                  Positioned(
                    top: -6,
                    left: -6,
                    child: Container(
                      height: 20,
                      width: 20,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          "12",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            label: '',
          ),

          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: ImageIcon(
                const AssetImage('assets/images/profile.png'),
                size: 24,
                color: _currentIndex == 3
                    ? AppColors.primary
                    : const Color(0xFF757575),
              ),
            ),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: ImageIcon(
                const AssetImage('assets/images/more.png'),
                size: 24,
                color: _currentIndex == 4
                    ? AppColors.primary
                    : const Color(0xFF757575),
              ),
            ),
            label: 'More',
          ),
        ],
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}
