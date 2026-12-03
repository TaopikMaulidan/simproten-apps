import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/profile_controller.dart';

class DashboardModel {
  final int totalUser;
  final int totalRuangan;
  final int totalBooking;
  final int ruanganTersedia;

  DashboardModel({
    required this.totalUser,
    required this.totalRuangan,
    required this.totalBooking,
    required this.ruanganTersedia,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalUser: json['total_user'],
      totalRuangan: json['total_ruangan'],
      totalBooking: json['total_booking'],
      ruanganTersedia: json['ruangan_tersedia'],
    );
  }
}

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
