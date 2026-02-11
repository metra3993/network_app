import 'package:flutter/material.dart';
import '../di.dart';
import 'store.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  Store get store => sl<Store>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: ListView(
        children: [
          const Text(
            'Избранные факты',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          if (store.favoriteFacts.isEmpty)
            const Text('Пока пусто'),

          ...store.favoriteFacts.map(
            (text) => Card(
              child: ListTile(
                title: Text(text),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    setState(() {
                      store.toggleFavoriteFact(text);
                    });
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 10),

          const Text(
            'Избранные шутки',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          if (store.favoriteJokes.isEmpty)
            const Text('Пока пусто'),

          ...store.favoriteJokes.map(
            (text) => Card(
              child: ListTile(
                title: Text(text),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    setState(() {
                      store.toggleFavoriteJoke(text);
                    });
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
