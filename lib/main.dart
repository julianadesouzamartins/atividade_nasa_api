import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // 1. Importar o pacote
import 'package:myapp/data/datasources/firebase_datasource.dart';
import 'package:myapp/data/datasources/nasa_datasource.dart';
import 'package:myapp/data/repositories/apod_repository_impl.dart';
import 'package:myapp/domain/repositories/apod_repository.dart';
import 'package:myapp/presentation/providers/apod_provider.dart';
import 'package:myapp/presentation/screens/home_screen.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Carregar o arquivo .env
  await dotenv.load(fileName: ".env");

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final NasaDataSource nasaDataSource = NasaDataSource();
        final FirebaseDataSource firebaseDataSource = FirebaseDataSource();

        final IApodRepository apodRepository = ApodRepositoryImpl(
          nasaDataSource: nasaDataSource,
          firebaseDataSource: firebaseDataSource,
        );

        return ApodProvider(apodRepository: apodRepository);
      },
      child: MaterialApp(
        title: 'NASA APOD',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.dark,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
