import 'package:get/get.dart';
import 'package:register_user/user/page/detail.dart';
import 'package:register_user/user/page/sign_up.dart';
import 'package:register_user/user/page/success.dart';
import 'package:register_user/user/page/list.dart';

import 'app_routes.dart';

class GotoPage {
  Future<void> userDetail(String uuid) async =>
      await Get.toNamed('${Routes.user.value}/$uuid');
  Future<void> page(Routes route) async => await Get.toNamed(route.value);
  Future<void> pop(Routes route) async => await Get.offAllNamed(route.value);
}

class AppPages {
  static final List<GetPage<dynamic>> routes = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: Routes.signUp.value,
      page: () => const SignupUserPage(),
    ),
    GetPage<dynamic>(
      name: Routes.success.value,
      page: () => const SuccessPage(),
    ),
    GetPage<dynamic>(name: Routes.users.value, page: () => UserListPage()),
    GetPage<dynamic>(
      name: '${Routes.user.value}/:uuid',
      page: () => UserDetailPage(id: Get.parameters['uuid'] ?? ''),
    ),
  ];
}
