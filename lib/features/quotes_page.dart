import 'package:flutter/material.dart';
import '../di.dart';
import '../data/api_ninjas_api.dart';
import '../data/models/fact.dart';
import 'store.dart';

class QuotesPage extends StatefulWidget {
  const QuotesPage({super.key});

  @override
  State<QuotesPage> createState() => _QuotesPageState();
}

class _QuotesPageState extends State<QuotesPage> {
  bool _loading = false;
  String? _error;
  List<Fact> _facts = [];

  ApiNinjasApi get api => sl<ApiNinjasApi>();
  Store get store => sl<Store>();

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final res = await api.getFacts();
      setState(() => _facts = res);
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
              label: const Text('Загрузить факты'),
            ),
          ),
          const SizedBox(height: 10),
          if (_loading) const LinearProgressIndicator(),
          if (_error != null) Text('Ошибка: $_error'),
          const SizedBox(height: 10),
          Expanded(
            child: _facts.isEmpty
                ? const Center(child: Text('Нажми кнопку, чтобы получить факты'))
                : ListView.separated(
                    itemCount: _facts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, i) {
                      final text = _facts[i].fact;
                      final isFav = store.isFavoriteFact(text);

                      return Card(
                        child: ListTile(
                          title: Text(text),
                          trailing: IconButton(
                            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                            onPressed: () {
                              setState(() => store.toggleFavoriteFact(text));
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
