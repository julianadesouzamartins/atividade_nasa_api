import 'package:equatable/equatable.dart';

// A entidade representa o objeto de negócio puro, sem detalhes de implementação.
class Apod extends Equatable {
  final String date;
  final String explanation;
  final String mediaType;
  final String title;
  final String url;

  const Apod({
    required this.date,
    required this.explanation,
    required this.mediaType,
    required this.title,
    required this.url,
  });

  @override
  List<Object?> get props => [date, explanation, mediaType, title, url];
}
