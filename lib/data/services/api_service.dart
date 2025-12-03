import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character_model.dart';
import '../models/paginated_response.dart';

class ApiService {
  static const String _baseUrl = 'https://rickandmortyapi.com/api';

  Future<PaginatedResponse<Character>> fetchCharacters({
    int page = 1,
    String? status,
    String? name,
  }) async {
    final queryParameters = {'page': page.toString()};
    if (status != null && status.isNotEmpty && status != 'All') {
      queryParameters['status'] = status;
    }
    if (name != null && name.isNotEmpty) {
      queryParameters['name'] = name;
    }

    final uri = Uri.parse(
      '$_baseUrl/character',
    ).replace(queryParameters: queryParameters);

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return PaginatedResponse.fromJson(
          json,
          (data) => Character.fromJson(data),
        );
      } else if (response.statusCode == 404) {
        return PaginatedResponse(
          info: Info(count: 0, pages: 0, next: null, prev: null),
          results: [],
        );
      } else {
        throw Exception('Failed to load characters: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to API: $e');
    }
  }
}
