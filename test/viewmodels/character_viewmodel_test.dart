import 'package:flutter_test/flutter_test.dart';
import 'package:multiverse_guide/data/models/character_model.dart';
import 'package:multiverse_guide/data/models/paginated_response.dart';
import 'package:multiverse_guide/data/repositories/character_repository.dart';
import 'package:multiverse_guide/viewmodels/character_viewmodel.dart';

class MockCharacterRepository implements CharacterRepository {
  bool shouldThrowError = false;

  @override
  Future<PaginatedResponse<Character>> getCharacters({
    int page = 1,
    String? status,
    String? name,
  }) async {
    if (shouldThrowError) {
      throw Exception('Mock Error');
    }

    return PaginatedResponse(
      info: Info(count: 1, pages: 1, next: null, prev: null),
      results: [
        Character(
          id: 1,
          name: 'Rick Sanchez',
          status: 'Alive',
          species: 'Human',
          type: '',
          gender: 'Male',
          origin: Location(name: 'Earth', url: ''),
          location: Location(name: 'Earth', url: ''),
          image: 'image_url',
          episode: [],
          url: '',
          created: '',
        ),
      ],
    );
  }
}

void main() {
  late CharacterViewModel viewModel;
  late MockCharacterRepository mockRepository;

  setUp(() {
    mockRepository = MockCharacterRepository();
    viewModel = CharacterViewModel(repository: mockRepository);
  });

  group('CharacterViewModel Tests', () {
    test('Initial state should be correct', () {
      expect(viewModel.characters, isEmpty);
      expect(viewModel.isLoading, isFalse);
      expect(viewModel.error, isNull);
    });

    test('loadCharacters should populate characters list on success', () async {
      await viewModel.loadCharacters(refresh: true);

      expect(viewModel.isLoading, isFalse);
      expect(viewModel.characters, isNotEmpty);
      expect(viewModel.characters.first.name, 'Rick Sanchez');
      expect(viewModel.error, isNull);
    });

    test('loadCharacters should set error on failure', () async {
      mockRepository.shouldThrowError = true;

      await viewModel.loadCharacters(refresh: true);

      expect(viewModel.isLoading, isFalse);
      expect(viewModel.characters, isEmpty);
      expect(viewModel.error, isNotNull);
      expect(viewModel.error, contains('Erro ao carregar personagens'));
    });
  });
}
