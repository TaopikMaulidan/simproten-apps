import 'package:get/get.dart';
import '../views/login_view.dart';
import '../views/register_view.dart';
import '../views/dashboard_view.dart';
import '../views/user_view.dart';
import '../views/ruangan_view.dart';
import '../views/booking_view.dart';
import '../views/profile_view.dart';
import '../controllers/login_controller.dart';
import '../controllers/register_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/profile_controller.dart';

class AppPages {
  static const initial = '/login';

  static final routes = [
    GetPage(
      name: '/login',
      page: () => const LoginView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LoginController())),
    ),
    GetPage(
      name: '/register',
      page: () => const RegisterView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => RegisterController())),
    ),
    GetPage(
      name: '/dashboard',
      page: () => const DashboardView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DashboardController());
        Get.lazyPut(() => ProfileController());
      }),
    ),
    GetPage(
      name: '/user',
      page: () => const UserView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => DashboardController())),
    ),
    GetPage(
      name: '/ruangan',
      page: () => const RuanganView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => DashboardController())),
    ),
    GetPage(
      name: '/booking',
      page: () => const BookingView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => DashboardController())),
    ),
    GetPage(
      name: '/profile',
      page: () => const ProfileView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ProfileController())),
    ),
  ];
}
