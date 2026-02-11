import 'package:flutter/material.dart';
import '../di.dart';
import '../data/api_ninjas_api.dart';
import '../data/models/joke.dart';
import 'store.dart';

class JokesPage extends StatefulWidget {
  const JokesPage({super.key});

  @override
  State<JokesPage> createState() => _JokesPageState();
}

class _JokesPageState extends State<JokesPage> {
  bool _loading = false;
  String? _error;
  List<Joke> _jokes = [];

  ApiNinjasApi get api => sl<ApiNinjasApi>();
  Store get store => sl<Store>();

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final res = await api.getJokes();
      setState(() => _jokes = res);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _load,
              icon: const Icon(Icons.cloud_download),
              label: const Text('Загрузить шутки'),
            ),
          ),
          const SizedBox(height: 10),
          if (_loading) const LinearProgressIndicator(),
          if (_error != null) Text('Ошибка: $_error'),
          const SizedBox(height: 10),
          Expanded(
            child: _jokes.isEmpty
                ? const Center(child: Text('Нажми кнопку, чтобы получить шутки'))
                : ListView.separated(
                    itemCount: _jokes.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, i) {
                      final text = _jokes[i].joke;
                      final isFav = store.isFavoriteJoke(text);

                      return Card(
                        child: ListTile(
                          title: Text(text),
                          trailing: IconButton(
                            icon: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                            ),
                            onPressed: () {
                              setState(() => store.toggleFavoriteJoke(text));
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
