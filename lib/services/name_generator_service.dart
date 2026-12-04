import 'package:english_words/english_words.dart';
import 'package:new_app/models/name_idea.dart';

/// Service responsible for generating random [NameIdea] instances.
class NameGeneratorService {
  NameIdea generateRandomIdea() {
    return NameIdea(WordPair.random());
  }
}
