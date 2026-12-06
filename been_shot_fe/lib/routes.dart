import 'package:go_router/go_router.dart';

import 'screens/debug_post_create.dart';
import 'screens/home.dart';
import 'screens/loading.dart';
import 'screens/login.dart';
import 'screens/signup.dart';

abstract class Routes {
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const loading = '/loading';

  /// 確認用。確認後にこの定数と下の GoRoute を削除する。
  static const debugPostCreate = '/debug-post-create';
}

final routes = <GoRoute>[
  GoRoute(path: Routes.login, builder: (ctx, state) => const LoginPage()),
  GoRoute(path: Routes.signup, builder: (ctx, state) => const SignupPage()),
  GoRoute(path: Routes.home, builder: (ctx, state) => const HomePage()),
  GoRoute(path: Routes.loading, builder: (ctx, state) => const LoadingPage()),
  GoRoute(
    path: Routes.debugPostCreate,
    builder: (ctx, state) => const DebugPostCreatePage(),
  ),
];
