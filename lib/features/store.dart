class Store {
  // избранные факты
  final List<String> favoriteFacts = [];

  // избранные шутки
  final List<String> favoriteJokes = [];

  // нормализация строки (ключевая штука)
  String _normalize(String text) {
    return text.trim();
  }

  // ===== FACTS =====
  bool isFavoriteFact(String text) {
    return favoriteFacts.contains(_normalize(text));
  }

  void toggleFavoriteFact(String text) {
    final value = _normalize(text);
    if (favoriteFacts.contains(value)) {
      favoriteFacts.remove(value);
    } else {
      favoriteFacts.insert(0, value);
    }
  }

  // ===== JOKES =====
  bool isFavoriteJoke(String text) {
    return favoriteJokes.contains(_normalize(text));
  }

  void toggleFavoriteJoke(String text) {
    final value = _normalize(text);
    if (favoriteJokes.contains(value)) {
      favoriteJokes.remove(value);
    } else {
      favoriteJokes.insert(0, value);
    }
  }
}
