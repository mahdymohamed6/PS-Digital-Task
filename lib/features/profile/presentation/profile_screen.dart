import 'package:flutter/material.dart';
import 'package:psdigital_task/core/constans.dart';
import 'package:psdigital_task/features/profile/presentation/widgets/profile_screen_body.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 17, top: 8, bottom: 8),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
            child: InkWell(
              borderRadius: BorderRadius.circular(5),
              // ignore: deprecated_member_use
              splashColor: Colors.grey.withOpacity(0.2),
              // ignore: deprecated_member_use
              highlightColor: Colors.grey.withOpacity(0.1),
              onTap: () => Navigator.of(context).maybePop(),

              child: Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Color(0xFFF2F3F6),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.arrow_back_ios_rounded,
                    color: Colors.black,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ),
        title: const Text("Profile", style: AppTextStyles.ScreenTitleStyle),
        centerTitle: false,
      ),
      body:  ProfileScreenBody(),
    );
  }
}
