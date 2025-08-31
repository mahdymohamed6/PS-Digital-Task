import 'package:psdigital_task/core/network/api_exceptions.dart';
import 'package:psdigital_task/core/network/api_service.dart';
import 'package:psdigital_task/features/menu/data/models/resturant_item_model.dart';


class RestaurantApiService {
  final String baseUrl = "https://fakerestaurantapi.runasp.net/api";

  // Future<List<RestaurantItemModel>> fetchItems() async {
  //   final response = await http.get(Uri.parse(baseUrl));

  //   if (response.statusCode == 200) {
  //     final List<dynamic> jsonList = json.decode(response.body);
  //     return jsonList.map((json) => RestaurantItemModel.fromJson(json)).toList();
  //   } else {
  //     throw Exception("Failed to load restaurant items");
  //   }
  // }

Future<List<RestaurantItemModel>> fetchItems() async {
  try {
    final jsonResponse = await ApiService(baseUrl: baseUrl).getRequest("/Restaurant/items");

    // jsonResponse is already decoded (Map/List), no need for jsonDecode
    final List<dynamic> jsonList = jsonResponse;

    return jsonList
        .map((json) => RestaurantItemModel.fromJson(json))
        .toList();
  } on BadRequestException catch (e) {
    throw Exception("Bad request: ${e.message}");
  } on NotFoundException catch (e) {
    throw Exception("Not found: ${e.message}");
  } on ServerException catch (e) {
    throw Exception("Server error: ${e.message}");
  } catch (e) {
    throw Exception("Unexpected error: $e");
  }
}


}
