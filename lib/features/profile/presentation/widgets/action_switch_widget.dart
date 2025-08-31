import 'package:flutter/material.dart';
import 'package:psdigital_task/core/constans.dart';
import 'package:psdigital_task/features/profile/presentation/widgets/custom_toggel.dart';

class ActionSwitchWidget extends StatelessWidget {
  const ActionSwitchWidget({super.key, required this.title, required this.subtitle, required this.imagePath});
final String title;
final String subtitle; 
final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 31, right: 16.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                imagePath,
                width: 20,
                height: 20,
                color: const Color(0xFF2D2A26),
              ),
              SizedBox(width: 9),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Texas Chicken Gothic Cnd',
                      fontWeight: FontWeight.w600,
                      fontSize: 17,
                      color: Color(0xFF2D2A26),
                      height: 1.0,
                      letterSpacing: 0.0,
                    ),
                  ),
                  SizedBox(height: 3),

                  Container(
                    width: 250,
                    child: Text(
                      subtitle,
                      style: const TextStyle(
                        fontFamily: 'Texas Chicken Gothic Cnd',
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: Color(0xFF757575),
                        height: 1.0,
                        letterSpacing: 0.0,
                      ),
                    ),
                  ),
                ],
              ),

              CustomToggle(
                activeColor: AppColors.primary,
                onChanged: (value) {
                  // Handle toggle change
                },
              ),
            ],
          ),
          const SizedBox(height: 21),
          title !='App Communication'
              ? const Divider(color: Color(0xFFF5F5F5))
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
