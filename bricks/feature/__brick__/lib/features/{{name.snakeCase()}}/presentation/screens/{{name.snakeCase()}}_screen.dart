import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_models/{{name.snakeCase()}}_view_model.dart';

class {{name.pascalCase()}}Screen extends StatelessWidget {
  const {{name.pascalCase()}}Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<{{name.pascalCase()}}ViewModel, bool>(
      (viewModel) => viewModel.isLoading,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('{{name.titleCase()}}')),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : FilledButton(
                onPressed: () => context.read<{{name.pascalCase()}}ViewModel>().load(),
                child: const Text('Load'),
              ),
      ),
    );
  }
}
