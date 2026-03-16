import 'package:get/get.dart';
import 'package:mypig_farm/app_routes.dart';
import 'package:mypig_farm/models/role_item.dart';

class RolesController extends GetxController {
  final userName = 'putu.darmasaya (4)'.obs;
  final userRole = 'MANAGER OPERATION'.obs;

  final roles = const <RoleItem>[
    RoleItem(
      name: 'komang.wira',
      employeeId: '1139616',
      email: 'komang.wira@pkt.co.id',
      position: 'Technical Service',
    ),
    RoleItem(
      name: 'wayan.adi',
      employeeId: '1139617',
      email: 'wayan.adi@pkt.co.id',
      position: 'SUPERVISOR Technical Service',
    ),
    RoleItem(
      name: 'kpsdenpasar.satwika',
      employeeId: '11396129',
      email: 'kpsdenspasar.satwika@pkt.co.id',
      position: 'Technical Service',
    ),
    RoleItem(
      name: 'kpsbali.edosuprianto',
      employeeId: '1142946',
      email: 'kpsbali.edosuprianto@pkt.co.id',
      position: 'SUPERVISOR Technical Service',
    ),
  ].obs;

  void openHome(RoleItem role) {
    Get.toNamed(AppRoutes.home, arguments: role);
  }
}
