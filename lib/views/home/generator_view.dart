import 'package:flutter/material.dart';
import 'package:new_app/view_models/namer_view_model.dart';
import 'package:new_app/widgets/big_card.dart';
import 'package:provider/provider.dart';

class GeneratorView extends StatelessWidget {
  const GeneratorView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<NamerViewModel>();
    final idea = viewModel.current;
    final icon =
        viewModel.isFavorite(idea) ? Icons.favorite : Icons.favorite_border;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BigCard(idea: idea),
            const SizedBox(height: 10),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: viewModel.toggleFavorite,
                  icon: Icon(icon),
                  label: const Text('Like'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: viewModel.getNext,
                  child: const Text('Generate'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
