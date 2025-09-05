import 'package:myapp/domain/entities/apod.dart';

// O modelo estende a entidade e adiciona a lógica de serialização.
class ApodModel extends Apod {
  ApodModel({
    required String date,
    required String explanation,
    required String mediaType,
    required String title,
    required String url,
  }) : super(
          date: date,
          explanation: explanation,
          mediaType: mediaType,
          title: title,
          url: url,
        );

  // Construtor de fábrica para criar um ApodModel a partir de um JSON.
  factory ApodModel.fromJson(Map<String, dynamic> json) {
    return ApodModel(
      date: json['date'],
      explanation: json['explanation'],
      mediaType: json['media_type'],
      title: json['title'],
      url: json['url'],
    );
  }

  // Método para converter o ApodModel em um JSON para o Firestore.
  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'explanation': explanation,
      'media_type': mediaType,
      'title': title,
      'url': url,
    };
  }
}
