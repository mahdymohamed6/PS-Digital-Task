import 'package:psdigital_task/features/menu/domain/entities/resturant_item_entity.dart';

class RestaurantItemModel extends RestaurantItemEntity {
  const RestaurantItemModel({
    required int itemID,
    required String itemName,
    required String itemDescription,
    required double itemPrice,
    required super.restaurantName,
    required int restaurantID,
    required super.imageUrl,
  }) : super(
          id: itemID,
          name: itemName,
          description: itemDescription,
          price: itemPrice,
          restaurantId: restaurantID,
        );

  factory RestaurantItemModel.fromJson(Map<String, dynamic> json) {
    return RestaurantItemModel(
      itemID: json['itemID'],
      itemName: json['itemName'],
      itemDescription: json['itemDescription'],
      itemPrice: json['itemPrice'],
      restaurantName: json['restaurantName'],
      restaurantID: json['restaurantID'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'itemID': id,
      'itemName': name,
      'itemDescription': description,
      'itemPrice': price,
      'restaurantName': restaurantName,
      'restaurantID': restaurantId,
      'imageUrl': imageUrl,
    };
  }
}
