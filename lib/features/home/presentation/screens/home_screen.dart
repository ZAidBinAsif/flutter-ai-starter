import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design_system/components/app_button.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../view_models/home_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.large),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.homeTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  Text(l10n.homeDescription, textAlign: TextAlign.center),
                  const SizedBox(height: AppSpacing.large),
                  _HomeStateSummary(viewModel: viewModel),
                  const SizedBox(height: AppSpacing.large),
                  AppButton(
                    label: viewModel.failure == null
                        ? l10n.homeLoadButton
                        : l10n.homeRetryButton,
                    onPressed: viewModel.isLoading
                        ? null
                        : () => context.read<HomeViewModel>().load(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeStateSummary extends StatelessWidget {
  const _HomeStateSummary({required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (viewModel.isLoading) {
      return Semantics(
        label: l10n.homeLoading,
        liveRegion: true,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (viewModel.failure != null) {
      return Text(l10n.homeError, textAlign: TextAlign.center);
    }

    if (viewModel.hasLoaded) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.homeLoadedCount(viewModel.checks.length)),
              const SizedBox(height: AppSpacing.small),
              for (final check in viewModel.checks) Text('- $check'),
            ],
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
