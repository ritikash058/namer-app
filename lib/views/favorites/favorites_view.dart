import 'package:flutter/material.dart';
import 'package:new_app/view_models/namer_view_model.dart';
import 'package:provider/provider.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<NamerViewModel>();

    if (viewModel.favorites.isEmpty) {
      return const Center(
        child: Text('No favorites yet.'),
      );
    }

    return GridView.extent(
      maxCrossAxisExtent: 600,
      childAspectRatio: 600 / 80,
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text('You have ${viewModel.favorites.length} favorites:'),
        ),
        for (final idea in viewModel.favorites)
          ListTile(
            leading: const Icon(Icons.favorite),
            title: Text(idea.asLowerCase),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => viewModel.removeFavorite(idea),
            ),
          ),
      ],
    );
  }
}
