import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../features/home/data/repositories/home_repository.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/home/presentation/view_models/home_view_model.dart';

class AppRouter {
  const AppRouter._();

  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return ChangeNotifierProvider<HomeViewModel>(
            create: (context) => HomeViewModel(context.read<HomeRepository>()),
            child: const HomeScreen(),
          );
        },
      ),
    ],
  );
}
