
import 'package:flutter/material.dart';
import 'package:psdigital_task/core/constans.dart';

class CategoryListViewItem extends StatelessWidget {
  final String imagePath;
  final String text;
  final bool isActive;

  const CategoryListViewItem({
    required this.imagePath,
    required this.text,
    required this.isActive,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.only(right: 15, left: 2),
          decoration: BoxDecoration(
            color: isActive ?  AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(29),
            border: Border.all(width: 1, color: AppColors.primary),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min, // Makes width dynamic
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: SizedBox.expand(   // forces child to fill container
                    child: 
                       Image.asset(
                          imagePath,
                          fit: BoxFit.cover,   // fills the box
                        ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Text(
                  text,
                  style: const TextStyle(
                    fontFamily: 'SairaSemiCondensed',
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    height: 1.0,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}