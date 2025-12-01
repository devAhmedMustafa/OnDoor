import 'package:dio/dio.dart';
import '../models/vendor.dart';
import '../../../core/network/dio_client.dart';

class VendorRepository {
  final Dio _dio;

  VendorRepository({Dio? dio}) : _dio = dio ?? DioClient.instance;

  Future<Vendor> fetchVendor(String id) async {
    try {
      final response = await _dio.get('/vendor/$id');
      // Assume API returns vendor with menu
      return Vendor.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      // For a demo, fallback to local preset
      return _fallbackVendor(id);
    }
  }

  Vendor _fallbackVendor(String id) {
    final sampleJson = {
      'id': id,
      'name': 'Fast Eats',
      'coverImage': 'https://picsum.photos/600/300',
      'rating': 4.5,
      'menu': [
        {
          'id': '1',
          'name': 'Chicken Burger',
          'description': 'Juicy chicken burger with lettuce',
          'price': 5.99,
          'imageUrl': 'https://picsum.photos/200/200?1',
        },
        {
          'id': '2',
          'name': 'Spaghetti Bolognese',
          'description': 'Classic bolognese',
          'price': 7.25,
          'imageUrl': 'https://picsum.photos/200/200?2',
        },
      ],
    };

    return Vendor.fromJson(sampleJson);
  }
}
