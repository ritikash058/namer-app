import 'package:flutter/material.dart';
import 'package:new_app/models/name_idea.dart';

class BigCard extends StatelessWidget {
  const BigCard({super.key, required this.idea});

  final NameIdea idea;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
    );

    return Card(
      color: theme.colorScheme.primary,
      elevation: 10,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          idea.asLowerCase,
          style: style,
          semanticsLabel: '${idea.first} ${idea.second}',
        ),
      ),
    );
  }
}
