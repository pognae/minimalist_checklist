import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'pages/home_page.dart';
import 'services/ad_service.dart';
import 'theme/app_theme.dart';
import 'controllers/todo_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await Get.putAsync(() => AdService().init());
  Get.put(TodoController());

  runApp(const Focus5App());
}

class Focus5App extends StatelessWidget {
  const Focus5App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Focus5',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.materialTheme(),
      home: const HomePage(),
    );
  }
}
