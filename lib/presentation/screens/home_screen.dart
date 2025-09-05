import 'package:flutter/material.dart';
import 'package:myapp/presentation/providers/apod_provider.dart';
import 'package:myapp/presentation/screens/favorites_screen.dart';
import 'package:provider/provider.dart';

// 1. Convertido para StatefulWidget
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // 2. Carrega os dados da APOD assim que a tela inicia
    // Usamos addPostFrameCallback para garantir que o context está disponível.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApodProvider>(context, listen: false).fetchApod();
    });
  }

  String _getProxiedUrl(String url) {
    return 'https://api.codetabs.com/v1/proxy/?quest=$url';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NASA APOD'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoritesScreen()),
              );
            },
          ),
        ],
      ),
      // 3. O Consumer continua sendo a forma correta de reconstruir a UI com base no estado
      body: Consumer<ApodProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.hasError) {
            return Center(child: Text('Error: ${provider.errorMessage}'));
          }

          if (provider.apod == null) {
            return const Center(child: Text('No data available. Press the refresh button.'));
          }

          if (provider.apod!.mediaType == 'image') {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: Image.network(_getProxiedUrl(provider.apod!.url)),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      provider.apod!.title,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      provider.apod!.date,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      provider.apod!.explanation,
                      textAlign: TextAlign.justify,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Today\'s content is a video and cannot be displayed here. Title: ${provider.apod!.title}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // 4. Para ações, usamos listen: false para apenas chamar a função
          final provider = Provider.of<ApodProvider>(context, listen: false);
          if (provider.apod != null && provider.apod!.mediaType == 'image') {
            provider.saveFavorite();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Saved to favorites!')),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Only images can be saved.')),
            );
          }
        },
        tooltip: 'Save Favorite',
        child: const Icon(Icons.save),
      ),
    );
  }
}
