import 'package:myapp/data/datasources/firebase_datasource.dart';
import 'package:myapp/data/datasources/nasa_datasource.dart';
import 'package:myapp/data/models/apod_model.dart';
import 'package:myapp/domain/entities/apod.dart';
import 'package:myapp/domain/repositories/apod_repository.dart';

class ApodRepositoryImpl implements IApodRepository {
  final NasaDataSource nasaDataSource;
  final FirebaseDataSource firebaseDataSource;

  ApodRepositoryImpl({
    required this.nasaDataSource,
    required this.firebaseDataSource,
  });

  @override
  Future<Apod> getApod() async {
    // A fonte de dados retorna um ApodModel, que é uma subclasse de Apod.
    // A conversão é implícita e segura aqui.
    final ApodModel apodModel = await nasaDataSource.getApod();
    return apodModel;
  }

  @override
  Future<void> saveFavorite(Apod apod) async {
    // Precisamos converter a entidade Apod de volta para um ApodModel para salvar.
    final apodModel = ApodModel(
      date: apod.date,
      explanation: apod.explanation,
      mediaType: apod.mediaType,
      title: apod.title,
      url: apod.url,
    );
    await firebaseDataSource.saveFavorite(apodModel);
  }

  @override
  Future<List<Apod>> getFavorites() async {
    // O datasource do Firebase retorna uma lista de ApodModels, que podemos retornar diretamente
    // como uma lista de Apods, pois ApodModel é um subtipo de Apod.
    return await firebaseDataSource.getFavorites();
  }
}
