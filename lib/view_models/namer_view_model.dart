import 'package:flutter/foundation.dart';
import 'package:new_app/models/name_idea.dart';
import 'package:new_app/services/name_generator_service.dart';

/// ViewModel managing the current name idea, favorites, and navigation state.
class NamerViewModel extends ChangeNotifier {
  NamerViewModel({NameGeneratorService? generatorService})
      : _generatorService = generatorService ?? NameGeneratorService() {
    _current = _generatorService.generateRandomIdea();
  }

  final NameGeneratorService _generatorService;

  late NameIdea _current;
  final List<NameIdea> _favorites = [];
  int _selectedIndex = 0;

  NameIdea get current => _current;
  List<NameIdea> get favorites => List.unmodifiable(_favorites);
  int get selectedIndex => _selectedIndex;

  bool isFavorite(NameIdea idea) => _favorites.contains(idea);

  void getNext() {
    debugPrint('Getting next idea...');
    _current = _generatorService.generateRandomIdea();
    notifyListeners();
    debugPrint('New idea: ${_current.asLowerCase}');
  }

  void toggleFavorite() {
    if (_favorites.contains(_current)) {
      _favorites.remove(_current);
    } else {
      _favorites.add(_current);
    }
    notifyListeners();
  }

  void removeFavorite(NameIdea idea) {
    _favorites.remove(idea);
    notifyListeners();
  }

  void setSelectedIndex(int index) {
    if (_selectedIndex == index) return;
    _selectedIndex = index;
    notifyListeners();
  }
}
