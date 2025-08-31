
import 'package:flutter/material.dart';

class RowText extends StatelessWidget {
  const RowText({
    super.key, required this.itemCount,
  });
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
       const Text('Sandwiches ', style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 22,
          height: 1.0,
          letterSpacing: 0,
        ),),
    Text("($itemCount items)", style:const TextStyle(
      fontFamily: 'SairaSemiCondensed',
          fontWeight: FontWeight.w400,
          fontSize: 16,
          height: 1.0,
          letterSpacing: 0,
        ),),
    
    
      ],
    );
  }
}
