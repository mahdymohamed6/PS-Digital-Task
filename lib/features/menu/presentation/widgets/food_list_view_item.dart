import 'package:flutter/material.dart';
import 'package:psdigital_task/features/menu/data/models/resturant_item_model.dart';
import 'package:psdigital_task/features/menu/presentation/widgets/plus_button.dart';
import 'package:psdigital_task/features/menu/presentation/widgets/trash_button.dart';

class FoodListViewItem extends StatefulWidget {
  final RestaurantItemModel item; // ✅ pass the item from API

  const FoodListViewItem({super.key, required this.item});

  @override
  State<FoodListViewItem> createState() => _FoodListViewItemState();
}

class _FoodListViewItemState extends State<FoodListViewItem> {
  bool isFavorite = false;
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(screenWidth * 0.03),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Left Image (from API or fallback asset)
            Container(
              color: const Color(0xFFF5F4F4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  widget.item.imageUrl.isNotEmpty
                      ? Image.network(
                          widget.item.imageUrl,
                          width: screenWidth * 0.32,
                          height: screenWidth * 0.45,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(
                          "assets/images/chickenBurger.png",
                          width: screenWidth * 0.32,
                          height: screenWidth * 0.32,
                          fit: BoxFit.contain,
                        ),
                        )
                      : Image.asset(
                          "assets/images/chickenBurger.png",
                          width: screenWidth * 0.32,
                          height: screenWidth * 0.32,
                          fit: BoxFit.contain,
                        ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.all(screenWidth * 0.02),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.item.name,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: screenWidth * 0.05,
                              height: 1.0,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : Colors.black,
                            size: screenWidth * 0.055,
                          ),
                          onPressed: () {
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                        ),
                      ],
                    ),

                    SizedBox(height: screenHeight * 0.01),

                    // ✅ Description
                    Text(
                      widget.item.description ,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: screenWidth * 0.04,
                        height: 1.0,
                        color: const Color(0xFF757575),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: screenHeight * 0.025),

                    // Customize button
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(screenWidth * 0.05),
                        onTap: () {
                          debugPrint("Customize tapped for ${widget.item.name}");
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.01,
                            vertical: screenHeight * 0.003,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Customize",
                                style: TextStyle(
                                  color: const Color(0xFF9A3324),
                                  fontWeight: FontWeight.w700,
                                  fontSize: screenWidth * 0.045,
                                  height: 1.0,
                                ),
                              ),
                              SizedBox(width: screenWidth * 0.018),
                              Container(
                                width: screenWidth * 0.045,
                                height: screenWidth * 0.045,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF9A3324),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: screenWidth * 0.025,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.01),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 13.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "${widget.item.price.toStringAsFixed(0)} BD",
                            style: TextStyle(
                              fontFamily: "SairaSemiCondensed",
                              color: const Color(0xFF2D2A26),
                              fontWeight: FontWeight.w700,
                              fontSize: screenWidth * 0.045,
                              height: 1.0,
                            ),
                          ),
                              SizedBox(width: screenWidth * 0.01),
                              Text(
                                "111 BD",
                                style: TextStyle(
                                  color: const Color(0xFF757575),
                                  fontFamily: "SairaSemiCondensed",
                                  fontWeight: FontWeight.w400,
                                  fontSize: screenWidth * 0.04,
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: const Color(0xFF757575),
                                ),
                              ),
                          counter == 0
                              ? GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      counter = 1;
                                    });
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: screenWidth * 0.01,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF6B318),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.add, color: Colors.black),
                                        Text(
                                          "Add To Cart",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w700,
                                            fontSize: screenWidth * 0.035,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : Row(
                                  children: [
                                    TrashButton(
                                      onTap: () {
                                        setState(() {
                                          if (counter > 0) counter--;
                                        });
                                      },
                                    ),
                                    SizedBox(width: screenWidth * 0.02),
                                    Text(
                                      counter.toString(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: screenWidth * 0.04,
                                        color: const Color(0xFF2D2A26),
                                      ),
                                    ),
                                    SizedBox(width: screenWidth * 0.02),
                                    PlusButton(
                                      onTap: () {
                                        setState(() {
                                          counter++;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
