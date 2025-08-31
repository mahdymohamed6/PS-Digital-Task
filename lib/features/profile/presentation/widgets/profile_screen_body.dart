import 'package:flutter/material.dart';
import 'package:psdigital_task/features/profile/presentation/widgets/action_switch_widget.dart';
import 'package:psdigital_task/features/profile/presentation/widgets/profile_action_list_view_item.dart';
import 'package:psdigital_task/features/profile/presentation/widgets/profile_details_card.dart';
import 'package:psdigital_task/features/profile/presentation/widgets/three_icon_row.dart';

class ProfileScreenBody extends StatelessWidget {
 const ProfileScreenBody({super.key});

  final actions =const [
    ProfileActionItem(
      imagePath: 'assets/images/ADDRESS.png',
      text: 'My Addresses',
    ),
    ProfileActionItem(
      imagePath: 'assets/images/password.png',
      text: 'Change Password',
    ),
    ProfileActionItem(imagePath: 'assets/images/offers.png', text: 'Offers'),
    ProfileActionItem(imagePath: 'assets/images/deals.png', text: 'Deals'),
    ProfileActionItem(
      imagePath: 'assets/images/notification.png',
      text: 'Notifications',
    ),
    ProfileActionItem(
      imagePath: 'assets/images/deletAccount.png',
      text: 'Delete my Account',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        // Top divider
        Container(height: 6, color: const Color(0xFFF5F4F4)),
        const SizedBox(height: 16),

        // Profile details card
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: ProfileDetailsCard(),
        ),

        const SizedBox(height: 29),
        const ThreeIconRow(),
        const SizedBox(height: 10),

        // Divider
        Container(height: 11, color: const Color(0xFFF5F4F4)),
        const SizedBox(height: 22),

        // Action items
        Padding(
          padding: const EdgeInsets.only(left: 26.0, right: 35),
          child: Column(
            children: actions.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ProfileActionsListViewItem(
                  imagePath: item.imagePath,
                  text: item.text,
                ),
              );
            }).toList(),
          ),
        ),

        // Bottom divider
        Container(height: 11, color: const Color(0xFFF5F4F4)),
        const SizedBox(height: 33),

        const ActionSwitchWidget(
          title: 'Marketing Communication',
          subtitle:
              'Once you open it you will receive emails and offer on your inbox',
          imagePath: 'assets/images/markting.png',
        ),
        const SizedBox(height: 20),
        const ActionSwitchWidget(
          title: 'App Communication',
          subtitle:
              'Once you open it you will receive Notifications from our app',
          imagePath: 'assets/images/phone.png',
        ),

      ],
    );
  }
}
