import 'package:flutter/material.dart';

class TrashButton extends StatelessWidget {
  const TrashButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // keep shadows outside the Material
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
        color: Colors.white, // <-- gives surface for ripple
        borderRadius: BorderRadius.circular(5),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(5),
          splashColor: Colors.grey.withOpacity(0.2), // ripple color
          highlightColor: Colors.grey.withOpacity(0.1), // pressed color
          child: const SizedBox(
            width: 37.2,
            height: 38,
            child: Center(
              child: Icon(
                Icons.delete,
                size: 16,
                color: Color(0xFF2D2A26),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
