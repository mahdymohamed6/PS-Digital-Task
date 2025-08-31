
import 'package:flutter/material.dart';

class ContainerWithShadow extends StatelessWidget {
  const ContainerWithShadow({
    super.key, required this.child,
  });
final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        boxShadow: [
          BoxShadow(
    // ignore: deprecated_member_use
    color: Colors.grey.withOpacity(0.3),
    blurRadius: 6,
    offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}