import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:focus5/controllers/todo_controller.dart';
import 'package:focus5/main.dart';
import 'package:focus5/services/ad_service.dart';

class TestAdService extends AdService {
  @override
  Future<AdService> init() async => this;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const pathChannel = MethodChannel('plugins.flutter.io/path_provider');

  setUp(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathChannel, (call) async {
      if (call.method == 'getApplicationDocumentsDirectory') {
        return '/tmp';
      }
      return null;
    });
    await GetStorage.init();
    Get.reset();
    await Get.putAsync(() => TestAdService().init());
    Get.put(TodoController());
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathChannel, null);
    Get.reset();
  });

  testWidgets('Focus5 타이틀이 표시된다', (WidgetTester tester) async {
    await tester.pumpWidget(const Focus5App());
    await tester.pump();
    expect(find.text('Focus5'), findsOneWidget);
  });
}
