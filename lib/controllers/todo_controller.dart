import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../models/todo_item.dart';

class TodoController extends GetxController {
  static const String _storageKey = 'focus5_todos';
  static const int maxTodos = 5;

  final GetStorage _box = GetStorage();

  final RxList<TodoItem> todos = <TodoItem>[].obs;

  /// 5개 모두 완료 시 confetti 트리거 (한 번 쏜 뒤 자동 리셋)
  final RxBool confettiBurst = false.obs;

  bool get isFull => todos.length >= maxTodos;

  bool get allFiveCompleted =>
      todos.length == maxTodos && todos.every((t) => t.done);

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  void _load() {
    final raw = _box.read(_storageKey);
    if (raw == null) return;
    try {
      final List<dynamic> list = jsonDecode(raw as String) as List<dynamic>;
      todos.assignAll(
        list
            .map((e) => TodoItem.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
      );
    } catch (_) {
      todos.clear();
    }
  }

  Future<void> _persist() async {
    final encoded = jsonEncode(todos.map((e) => e.toJson()).toList());
    await _box.write(_storageKey, encoded);
  }

  String? tryAdd(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return '할 일을 입력해 주세요.';
    if (isFull) return '오늘의 할 일은 최대 $maxTodos개까지예요.';
    todos.add(TodoItem(id: DateTime.now().microsecondsSinceEpoch.toString(), title: trimmed));
    _persist();
    _maybeConfetti();
    return null;
  }

  void toggleDone(String id) {
    final i = todos.indexWhere((t) => t.id == id);
    if (i < 0) return;
    todos[i].done = !todos[i].done;
    todos.refresh();
    _persist();
    _maybeConfetti();
  }

  void clearAll() {
    todos.clear();
    confettiBurst.value = false;
    _persist();
  }

  void acknowledgeConfetti() {
    confettiBurst.value = false;
  }

  void _maybeConfetti() {
    if (allFiveCompleted) {
      confettiBurst.value = true;
    }
  }
}
