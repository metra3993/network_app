import 'package:flutter/material.dart';
import '../di.dart';
import 'favorites_page.dart';
import 'jokes_page.dart';
import 'quotes_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [
      QuotesPage(),
      JokesPage(),
      FavoritesPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Работа с сетью (api-ninjas + Dio)'),
        actions: [
          IconButton(
            tooltip: 'API Key',
            icon: const Icon(Icons.key),
            onPressed: () async {
              final controller = TextEditingController(text: readApiToken() ?? '');
              final token = await showDialog<String?>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('API Ninjas Key'),
                  content: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Вставь API key сюда',
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, null),
                      child: const Text('Отмена'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, controller.text),
                      child: const Text('Сохранить'),
                    ),
                  ],
                ),
              );

              if (token != null) {
                await saveApiToken(token);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('API key сохранён')),
                  );
                }
              }
            },
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.format_quote), label: 'Факты'),
          NavigationDestination(icon: Icon(Icons.sentiment_satisfied), label: 'Шутки'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Избранное'),
        ],
      ),
    );
  }
}
