import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/core/api_service.dart';
import 'package:rick_and_morty_app/models/character.dart';

enum ViewState { initial, loading, loaded, error }

class CharacterProvider extends ChangeNotifier {
  final ApiService _apiService;

  CharacterProvider(this._apiService);

  ViewState _state = ViewState.initial;
  ViewState get state => _state;

  List<Character> _characters = [];
  List<Character> get characters => _characters;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  int _currentPage = 1;
  bool _hasNextPage = true;
  String? _currentSearchQuery;

  bool get isFetchingMore => _state == ViewState.loading && _characters.isNotEmpty;

  Future<void> fetchCharacters({String? name}) async {
    // Se for uma nova busca, reseta tudo
    if (name != null && name != _currentSearchQuery) {
      _characters = [];
      _currentPage = 1;
      _hasNextPage = true;
      _currentSearchQuery = name;
    }

    // Evita chamadas duplicadas ou desnecessárias
    if (state == ViewState.loading || !_hasNextPage) return;

    _state = ViewState.loading;
    notifyListeners();

    try {
      final response = await _apiService.getCharacters(_currentPage, name: _currentSearchQuery);

      final newCharacters = (response['results'] as List)
          .map((charJson) => Character.fromJson(charJson))
          .toList();

      _characters.addAll(newCharacters);
      _hasNextPage = response['info']['next'] != null;
      _currentPage++;
      _state = ViewState.loaded;

    } catch (e) {
      _state = ViewState.error;
      _errorMessage = 'Falha ao carregar os personagens. Verifique sua conexão.';
    }

    notifyListeners();
  }
}