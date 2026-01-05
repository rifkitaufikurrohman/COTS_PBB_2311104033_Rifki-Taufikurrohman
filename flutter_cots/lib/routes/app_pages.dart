import 'package:get/get.dart';
import '../presentation/pages/beranda.dart';
import '../presentation/pages/daftar_tugas.dart';
import '../presentation/pages/detail_tugas.dart';
import '../presentation/pages/tambah_tugas.dart';
import '../controllers/task_controller.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.beranda,
      page: () => Beranda(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TaskController());
      }),
    ),
    GetPage(
      name: AppRoutes.daftarTugas,
      page: () => DaftarTugas(),
    ),
    GetPage(
      name: AppRoutes.detailTugas,
      page: () => DetailTugas(),
    ),
    GetPage(
      name: AppRoutes.tambahTugas,
      page: () => TambahTugas(),
    ),
  ];
}