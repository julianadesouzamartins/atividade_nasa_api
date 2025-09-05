import 'package:flutter/material.dart';
import 'package:myapp/domain/entities/apod.dart';
import 'package:myapp/domain/repositories/apod_repository.dart';

class ApodProvider with ChangeNotifier {
  final IApodRepository apodRepository;

  ApodProvider({required this.apodRepository}) {
    fetchApod(); // Carrega a imagem do dia ao iniciar
  }

  Apod? _apod;
  Apod? get apod => _apod;

  List<Apod> _favorites = [];
  List<Apod> get favorites => _favorites;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // 1. Novas propriedades para tratamento de erro
  bool _hasError = false;
  bool get hasError => _hasError;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  Future<void> fetchApod() async {
    _isLoading = true;
    _hasError = false; // Reseta o estado de erro
    notifyListeners();

    try {
      // 2. Tenta buscar os dados
      _apod = await apodRepository.getApod();
    } catch (e) {
      // 3. Se der erro, atualiza o estado de erro
      _hasError = true;
      _errorMessage = 'Failed to load data: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveFavorite() async {
    if (_apod != null) {
      await apodRepository.saveFavorite(_apod!);
    }
  }

  Future<void> getFavorites() async {
    _favorites = await apodRepository.getFavorites();
    notifyListeners();
  }
}
