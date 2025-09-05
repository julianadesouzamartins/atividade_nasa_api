import 'package:flutter/material.dart';
import 'package:myapp/presentation/providers/apod_provider.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    super.initState();
    // Carrega os favoritos ao iniciar a tela
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApodProvider>(context, listen: false).getFavorites();
    });
  }

  // Função para criar a URL com proxy
  String _getProxiedUrl(String url) {
    return 'https://api.codetabs.com/v1/proxy/?quest=$url';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: Consumer<ApodProvider>(
        builder: (context, provider, child) {
          if (provider.favorites.isEmpty) {
            return const Center(child: Text('No favorites saved yet.'));
          }

          return ListView.builder(
            itemCount: provider.favorites.length,
            itemBuilder: (context, index) {
              final apod = provider.favorites[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      _getProxiedUrl(apod.url),
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      // Mostra um ícone de erro se a imagem não carregar
                      errorBuilder: (context, error, stackTrace) => 
                        const Icon(Icons.error, size: 40),
                    ),
                  ),
                  title: Text(apod.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(apod.date),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
