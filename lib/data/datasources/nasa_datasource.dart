import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart'; // 1. Importar o pacote
import 'package:myapp/data/models/apod_model.dart';

class NasaDataSource {
  // 2. Buscar a chave de API do ambiente
  final String apiKey = dotenv.env['NASA_API_KEY'] ?? 'DEMO_KEY';

  Future<ApodModel> getApod() async {
    // Usar uma URI mais segura e limpa
    final uri = Uri.https('api.nasa.gov', '/planetary/apod', {
      'api_key': apiKey,
    });

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return ApodModel.fromJson(json.decode(response.body));
    } else {
      // Fornecer mais detalhes no erro
      throw Exception('Failed to load APOD. Status code: ${response.statusCode}, Body: ${response.body}');
    }
  }
}
