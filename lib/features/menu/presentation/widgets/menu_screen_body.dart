import 'package:flutter/material.dart';
import 'package:psdigital_task/core/constans.dart';
import 'package:psdigital_task/features/menu/data/models/category_item_model.dart';
import 'package:psdigital_task/features/menu/data/models/resturant_item_model.dart';
import 'package:psdigital_task/features/menu/data/services/resturant_api_service.dart';
import 'package:psdigital_task/features/menu/presentation/widgets/category_list_view .dart';
import 'package:psdigital_task/features/menu/presentation/widgets/food_list_view_item.dart';
import 'package:psdigital_task/features/menu/presentation/widgets/row_text.dart';

class MenuScreenBody extends StatefulWidget {
  const MenuScreenBody({super.key});

  @override
  State<MenuScreenBody> createState() => _MenuScreenBodyState();
}

class _MenuScreenBodyState extends State<MenuScreenBody> {
  final List<CategoryItemModel> categories = [
    CategoryItemModel(
      imagePath: 'assets/images/burger.png',
      text: 'Sandwiches',
    ),
    CategoryItemModel(
      imagePath: 'assets/images/food.png',
      text: 'Limited Time Offers',
    ),
    CategoryItemModel(
      imagePath: 'assets/images/food.png',
      text: 'Star Box Meals',
    ),
  ];

  int activeIndex = 0;

  late Future<List<RestaurantItemModel>> itemsFuture;
  final apiService = RestaurantApiService();

  @override
  void initState() {
    super.initState();
    itemsFuture = apiService.fetchItems();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Categories Row
        CategoryListView(
          items: categories,
          activeIndex: activeIndex,
          onItemTap: (index) {
            setState(() {
              activeIndex = index;
            });
          },
        ),

        const SizedBox(height: 28),

        /// API Items + RowText with dynamic count
        Expanded(
          child: FutureBuilder<List<RestaurantItemModel>>(
            future: itemsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(

                  color: AppColors.primary,
                ));
              } else if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text("No items found"));
              }

              final items = snapshot.data!;

              return Column(
                children: [
                  /// 👇 RowText shows count dynamically
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: RowText(itemCount: items.length),
                  ),
                  const SizedBox(height: 24),

                  /// The list of items
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: FoodListViewItem(item: item),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
