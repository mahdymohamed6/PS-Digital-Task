class RestaurantItemEntity {
  final int id;
  final String name;
  final String description;
  final double price;
  final String restaurantName;
  final int restaurantId;
  final String imageUrl;

  const RestaurantItemEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.restaurantName,
    required this.restaurantId,
    required this.imageUrl,
  });
}
