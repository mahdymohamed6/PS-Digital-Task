import 'package:flutter/material.dart';
import 'package:psdigital_task/core/constans.dart';

class PlusButton extends StatelessWidget {
  const PlusButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // Shadows outside the button
        boxShadow: const [
          BoxShadow(
            color: Color(0x4D000000),
            offset: Offset(0, 1),
            blurRadius: 3,
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Color(0x26000000),
            offset: Offset(0, 4),
            blurRadius: 8,
            spreadRadius: 3,
          ),
        ],
        borderRadius: BorderRadius.circular(5),
      ),
      child: Material(
        color:  AppColors.primary, // container color (you can change it)
        borderRadius: BorderRadius.circular(5),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(5),
          splashColor: Colors.white.withOpacity(0.2), // ripple color
          highlightColor: Colors.white.withOpacity(0.1), // pressed effect
          child: const SizedBox(
            width: 37.2,
            height: 38,
            child: Center(
              child: Icon(
                Icons.add,
                size: 16,
                color: Colors.white, // icon color
              ),
            ),
          ),
        ),
      ),
    );
  }
}
