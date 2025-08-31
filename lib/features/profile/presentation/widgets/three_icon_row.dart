
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ThreeIconRow extends StatelessWidget {
  const ThreeIconRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          children: [
            Container(
              height: 82,
              width: 82,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromRGBO(254, 250, 239, 1),
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/images/fav.svg',
                  height: 55,
                  width: 55,
                ),
              ),
            ),
            const SizedBox(height: 4),
    
            const Text(
              'Favorites',
              style: TextStyle(
                fontFamily: 'Texas Chicken Gothic Cnd',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Colors.black,
                height: 1.0,
                letterSpacing: 0.0,
              ),
            ),
          ],
        ),
    
        Column(
          children: [
            Container(
              height: 82,
              width: 82,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromRGBO(254, 250, 239, 1),
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/images/rewards.svg',
                  height: 55,
                  width: 55,
                ),
              ),
            ),
            const SizedBox(height: 4),
    
            const Text(
              'Rewards',
              style: TextStyle(
                fontFamily: 'Texas Chicken Gothic Cnd',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Colors.black,
                height: 1.0,
                letterSpacing: 0.0,
              ),
            ),
          ],
        ),
        Column(
          children: [
            Container(
              height: 82,
              width: 82,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromRGBO(254, 250, 239, 1),
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/images/orders.svg',
                  height: 55,
                  width: 55,
                ),
              ),
            ),
            const SizedBox(height: 4),
    
            const Text(
              'Orders',
              style: TextStyle(
                fontFamily: 'Texas Chicken Gothic Cnd',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Colors.black,
                height: 1.0,
                letterSpacing: 0.0,
              ),
            ),
    ],
        ),
      ],
    );
  }
}
