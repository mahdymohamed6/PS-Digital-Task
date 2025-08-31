import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:psdigital_task/features/menu/data/models/resturant_item_model.dart';


class RestaurantApiService {
  final String baseUrl = "https://fakerestaurantapi.runasp.net/api/Restaurant/items";

  Future<List<RestaurantItemModel>> fetchItems() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => RestaurantItemModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load restaurant items");
    }
  }
}
