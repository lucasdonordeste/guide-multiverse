import '../models/character_model.dart';
import '../models/paginated_response.dart';
import '../services/api_service.dart';

class CharacterRepository {
  final ApiService _apiService;

  CharacterRepository({ApiService? apiService})
    : _apiService = apiService ?? ApiService();

  Future<PaginatedResponse<Character>> getCharacters({
    int page = 1,
    String? status,
    String? name,
  }) {
    return _apiService.fetchCharacters(page: page, status: status, name: name);
  }
}
