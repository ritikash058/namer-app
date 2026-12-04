import 'package:flutter/material.dart';
import 'package:new_app/view_models/namer_view_model.dart';
import 'package:new_app/views/favorites/favorites_view.dart';
import 'package:new_app/views/home/generator_view.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<NamerViewModel>();

    final Widget page = switch (viewModel.selectedIndex) {
      0 => const GeneratorView(),
      1 => const FavoritesView(),
      _ => throw UnimplementedError('no widget for ${viewModel.selectedIndex}'),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          body: Row(
            children: [
              SafeArea(
                child: NavigationRail(
                  extended: constraints.maxWidth >= 600,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.favorite),
                      label: Text('Favorites'),
                    ),
                  ],
                  selectedIndex: viewModel.selectedIndex,
                  onDestinationSelected: viewModel.setSelectedIndex,
                ),
              ),
              Expanded(
                child: Container(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: page,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
