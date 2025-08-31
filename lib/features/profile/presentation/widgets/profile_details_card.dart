import 'package:flutter/material.dart';
import 'package:psdigital_task/core/constans.dart';
import 'package:psdigital_task/core/widgets/container_with_shadow.dart';

class ProfileDetailsCard extends StatelessWidget {
  const ProfileDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerWithShadow(
      child: Column(
        children: [
          // Logout Button (top right)
          Padding(
            padding: const EdgeInsets.only(top: 10, right: 11),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      // Handle logout action
                    },
                    child: Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(
                            color: Color(0xFF9A3324),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Image.asset(
                              'assets/images/power.png',
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Text(
                          'Logout',
                          style: TextStyle(
                            fontFamily: 'Texas Chicken Gothic Cnd',
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            color: Color(0xFF757575),
                            height: 1.0,
                            letterSpacing: 0.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Profile Info
          Padding(
            padding: const EdgeInsets.only(left: 15, bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar Circle
                Container(
                  height: 63,
                  width: 63,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD9D9D9),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      'A',
                      style: TextStyle(
                        fontFamily: 'Texas Chicken Gothic Cnd',
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        color: Color(0xFF000000),
                        height: 1.0,
                        letterSpacing: 0.0,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Name, Phone, Email, and Button
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ahmed Magdy',
                        style: TextStyle(
                          fontFamily: 'Texas Chicken Gothic Cnd',
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                          color: Color(0xFF000000),
                          height: 1.0,
                          letterSpacing: 0.0,
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Phone Row
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/flag.png',
                            width: 33,
                            height: 33,
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            '012-000-00-663',
                            style: TextStyle(
                              fontFamily: 'Texas Chicken Gothic Cnd',
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                              color: Color(0xFF000000),
                              height: 1.0,
                              letterSpacing: 0.0,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),

                      // Email
                      const Text(
                        'ahmed@paradigmegypt.com',
                        style: TextStyle(
                          fontFamily: 'Texas Chicken Gothic Cnd',
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Color(0xFF757575),
                          height: 1.0,
                          letterSpacing: 0.0,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Update Profile Button
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 23,left: 40,right: 40),
            child: Material(
              child: InkWell(
                                    borderRadius: BorderRadius.circular(12),

                onTap: () {
                  print('Update Profile');
                },
                child: Ink(
                  height: 40,
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Center(
                    child: Text(
                      'Update Profile',
                      style: TextStyle(
                        fontFamily: 'Texas Chicken Gothic Cnd',
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        color: Color(0xFF2D2A26),
                        height: 1.0,
                        letterSpacing: 0.0,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
