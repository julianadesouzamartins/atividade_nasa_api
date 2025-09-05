import 'package:myapp/domain/entities/apod.dart';

abstract class IApodRepository {
  // Assinatura do método corrigida: não precisa mais de uma data
  Future<Apod> getApod();
  Future<void> saveFavorite(Apod apod);
  Future<List<Apod>> getFavorites();
}
