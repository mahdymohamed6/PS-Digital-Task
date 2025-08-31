import 'package:flutter/material.dart';
import 'package:psdigital_task/core/constans.dart';

class ProfileActionItem {
  final String imagePath;
  final String text;
    const  ProfileActionItem({
    required this.imagePath,
    required this.text,
  });
}

class ProfileActionsListViewItem extends StatelessWidget {
  final String imagePath;
  final String text;

  const ProfileActionsListViewItem({
    required this.imagePath,
    required this.text,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                // ✅ Wrap image in Stack for badge
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    text == 'Delete my Account'
                        ? Image.asset(
                            imagePath,
                            width: 20,
                            height: 20,
                            color: const Color(0xFF9A3324),
                          )
                        : Image.asset(
                            imagePath,
                            width: 20,
                            height: 20,
                            color: const Color(0xFF2D2A26),
                          ),

                    // ✅ show static badge "2" only for Notifications
                    if (text == "Notifications")
                      Positioned(
                        top: -7,
                        right: -6,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColors.primary, // app primary color
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 11,
                            minHeight: 11,
                          ),
                          child: const Center(
                            child: Text(
                              "2", // static number
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 10),
           text=='Delete my Account' ?   Text(
                    text,
                    style: const TextStyle(
                      fontFamily: 'Texas Chicken Gothic Cnd',
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    color: Color(0xFF9A3324),
                    height: 1.0,
                    letterSpacing: 0.0,
                  ),
                ):
                  Text(
                    text,
                    style: const TextStyle(
                      fontFamily: 'Texas Chicken Gothic Cnd',
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    color: Color(0xFF2D2A26),
                    height: 1.0,
                    letterSpacing: 0.0,
                  ),
                ),
              ],
            ),
       text=='Delete my Account' ? Container():
              const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Color(0xFF2D2A26),
              size: 16,
            ) 
          ],
        ),
        const SizedBox(height: 15),


text != 'Delete my Account'
    ? const Divider(color: Color(0xFFF5F5F5))
    : const SizedBox.shrink(),
      ],
    );
  }
}
