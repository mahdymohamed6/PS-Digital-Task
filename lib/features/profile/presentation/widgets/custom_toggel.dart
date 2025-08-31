import 'package:flutter/material.dart';

class CustomToggle extends StatefulWidget {
  final bool initialValue;
  final Color activeColor;
  final Function(bool)? onChanged;

  const CustomToggle({
    super.key,
    this.initialValue = false,
    required this.activeColor,
    this.onChanged,
  });

  @override
  State<CustomToggle> createState() => _CustomToggleState();
}

class _CustomToggleState extends State<CustomToggle>
    with SingleTickerProviderStateMixin {
  late bool isActive;

  @override
  void initState() {
    super.initState();
    isActive = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() => isActive = !isActive);
        widget.onChanged?.call(isActive);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 60,
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF2D2A26), // dark background
          borderRadius: BorderRadius.circular(20),
        ),
        child: Align(
          alignment: isActive ? Alignment.centerRight : Alignment.centerLeft,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: isActive ? widget.activeColor : Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                if (isActive)
                  BoxShadow(
                    color: widget.activeColor.withOpacity(0.5),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
              ],
            ),
            child: const Icon(
              Icons.check,
              size: 16,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
