import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../features/home/data/repositories/home_repository.dart';
import '../features/home/data/services/home_local_service.dart';

class AppDependencies extends StatelessWidget {
  const AppDependencies({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<HomeLocalService>(create: (_) => const HomeLocalService()),
        Provider<HomeRepository>(
          create: (context) =>
              HomeRepositoryImpl(context.read<HomeLocalService>()),
        ),
      ],
      child: child,
    );
  }
}
