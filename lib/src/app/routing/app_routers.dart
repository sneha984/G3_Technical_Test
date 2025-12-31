import 'package:g3_technical/src/features/data/presentation/view_models/personal/personal_vm.dart';
import 'package:g3_technical/src/features/data/presentation/view_models/splash/splash_vm.dart';
import 'package:get/get.dart';

import '../../features/data/presentation/screens/login/login_screen.dart';
import '../../features/data/presentation/screens/personal/personal_add_screen.dart';
import '../../features/data/presentation/screens/personal/personal_list_screen.dart';
import '../../features/data/presentation/splash/splash_screen.dart';
import '../../features/data/presentation/view_models/login/login_vm.dart';

abstract class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String personal = '/personal-list';
  static const String addPersonal = '/personal-add';

  static final List<GetPage> routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: BindingsBuilder(() {
        Get.put<SplashViewModel>(SplashViewModel());
      }),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: login,
      page: () => const LoginScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LoginViewModel>(() => LoginViewModel(), fenix: true);
      }),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: personal,
      page: () => const PersonalListScreen(),
      binding: BindingsBuilder(() {
        Get.put(AddPersonalVM());
      }),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: addPersonal,
      page: () => const PersonalAddScreen(),
      binding: BindingsBuilder(() {
        Get.put(AddPersonalVM());
      }),
      transition: Transition.fadeIn,
    ),
  ];
}
