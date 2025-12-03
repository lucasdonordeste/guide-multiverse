import 'dart:async';
import 'package:flutter/foundation.dart';
import '../data/models/character_model.dart';
import '../data/repositories/character_repository.dart';

class CharacterViewModel extends ChangeNotifier {
  final CharacterRepository _repository;

  CharacterViewModel({CharacterRepository? repository})
    : _repository = repository ?? CharacterRepository();

  List<Character> _characters = [];
  List<Character> get characters => _characters;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  String? _error;
  String? get error => _error;

  int _currentPage = 1;
  bool _hasMore = true;
  String _currentStatus = 'All';
  String get currentStatus => _currentStatus;

  String _currentSearch = '';
  String get currentSearch => _currentSearch;

  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void setSearch(String query) {
    if (_currentSearch == query) return;

    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      _currentSearch = query;
      loadCharacters(refresh: true);
    });
  }

  Future<void> loadCharacters({bool refresh = false}) async {
    if (_isLoading || (_isLoadingMore && !refresh)) return;

    if (refresh) {
      _isLoading = true;
      _currentPage = 1;
      _characters = [];
      _hasMore = true;
      _error = null;
      notifyListeners();
    } else {
      if (!_hasMore) return;
      _isLoadingMore = true;
      notifyListeners();
    }

    try {
      final response = await _repository.getCharacters(
        page: _currentPage,
        status: _currentStatus == 'All' ? null : _currentStatus,
        name: _currentSearch.isEmpty ? null : _currentSearch,
      );

      if (refresh) {
        _characters = response.results;
      } else {
        _characters.addAll(response.results);
      }

      _hasMore = response.info.next != null;
      if (_hasMore) {
        _currentPage++;
      }
      _error = null;
    } catch (e) {
      final errorString = e.toString();
      if (errorString.contains('SocketException') ||
          errorString.contains('Failed host lookup')) {
        _error =
            'Sem conexão com a internet.\nVerifique sua rede e tente novamente.';
      } else {
        _error = 'Erro ao carregar personagens.\nTente novamente mais tarde.';
      }
    } finally {
      _isLoading = false;
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  void setFilter(String status) {
    if (_currentStatus == status) return;
    _currentStatus = status;
    loadCharacters(refresh: true);
  }
}
