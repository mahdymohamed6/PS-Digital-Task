import 'package:flutter/material.dart';
import 'package:psdigital_task/features/menu/data/models/category_item_model.dart';
import 'package:psdigital_task/features/menu/presentation/widgets/category_listview_item.dart';

class CategoryListView extends StatelessWidget {
  final List<CategoryItemModel> items;
  final int activeIndex;
  final ValueChanged<int> onItemTap;

  const CategoryListView({
    super.key,
    required this.items,
    required this.activeIndex,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: SizedBox(
        height: 36,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: items.length,
          padding: const EdgeInsets.only(left: 16),
          itemBuilder: (context, index) {
            final item = items[index];
            final isActive = index == activeIndex;
      
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => onItemTap(index),
                child: CategoryListViewItem(
                  imagePath: item.imagePath,
                  text: item.text,
                  isActive: isActive,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
