import 'package:english_words/english_words.dart';

/// Represents a generated two-word name idea in the domain model layer.
class NameIdea {
  const NameIdea(this.pair);

  final WordPair pair;

  String get first => pair.first;
  String get second => pair.second;
  String get asLowerCase => pair.asLowerCase;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NameIdea && runtimeType == other.runtimeType && pair == other.pair;

  @override
  int get hashCode => pair.hashCode;
}
