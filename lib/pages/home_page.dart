import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/todo_controller.dart';
import '../models/todo_item.dart';
import '../services/ad_service.dart';
import '../theme/app_theme.dart';
import '../widgets/ambient_orbs.dart';
import '../widgets/glass_card.dart';
import '../widgets/scale_interactive.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _input = TextEditingController();
  final FocusNode _inputFocus = FocusNode();
  late final ConfettiController _confetti;
  late final Worker _confettiWorker;

  TodoController get _todos => Get.find<TodoController>();
  AdService get _ads => Get.find<AdService>();

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(milliseconds: 2200));
    _confettiWorker = ever<bool>(_todos.confettiBurst, (burst) {
      if (burst) {
        _confetti.play();
        _todos.acknowledgeConfetti();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _requestInputFocus();
    });
  }

  /// 입력 가능할 때 작업 추가 필드에 포커스를 둡니다(바로 타이핑 가능).
  void _requestInputFocus() {
    if (!mounted || _todos.isFull) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _todos.isFull) return;
      FocusScope.of(context).requestFocus(_inputFocus);
    });
  }

  @override
  void dispose() {
    _confettiWorker.dispose();
    _confetti.dispose();
    _inputFocus.dispose();
    _input.dispose();
    super.dispose();
  }

  Future<void> _resetAll() async {
    await _ads.loadInterstitial();
    await _ads.showInterstitialThen(_todos.clearAll);
    _requestInputFocus();
  }

  void _submit() {
    final err = _todos.tryAdd(_input.text);
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
      return;
    }
    _input.clear();
    _requestInputFocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient)),
          const AmbientOrbs(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Focus5',
                    style: AppTheme.titleStyle(context).copyWith(fontSize: 28),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '오늘은 다섯 가지만.',
                    style: AppTheme.captionStyle(context),
                  ),
                  const SizedBox(height: 20),
                  Obx(() {
                    final full = _todos.isFull;
                    return GlassCard(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _input,
                              focusNode: _inputFocus,
                              autofocus: true,
                              enabled: !full,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => full ? null : _submit(),
                              style: AppTheme.bodyStyle(context),
                              decoration: InputDecoration(
                                hintText: full
                                    ? '할 일이 가득 찼어요 (최대 5개)'
                                    : '새 할 일을 입력하세요',
                                border: InputBorder.none,
                                isDense: true,
                                hintStyle: AppTheme.captionStyle(context),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ScaleInteractive(
                            onTap: _submit,
                            child: GlassCard(
                              borderRadius: 18,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              child: Icon(
                                Icons.add_rounded,
                                color: full
                                    ? theme.colorScheme.onSurface.withValues(alpha: 0.35)
                                    : theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Obx(() {
                      final list = _todos.todos;
                      if (list.isEmpty) {
                        return Center(
                          child: Text(
                            '할 일을 추가해 보세요.',
                            style: AppTheme.captionStyle(context),
                          ),
                        );
                      }
                      return ListView.separated(
                        itemCount: list.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, i) {
                          final TodoItem item = list[i];
                          return ScaleInteractive(
                            onTap: () {
                              _todos.toggleDone(item.id);
                              _requestInputFocus();
                            },
                            child: GlassCard(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 200),
                                style: AppTheme.bodyStyle(context).copyWith(
                                  decoration:
                                      item.done ? TextDecoration.lineThrough : TextDecoration.none,
                                  decorationColor: const Color(0xFF636E72),
                                  color: item.done
                                      ? const Color(0xFF636E72).withValues(alpha: 0.85)
                                      : const Color(0xFF2D3436),
                                ),
                                child: Text(item.title),
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  ScaleInteractive(
                    onTap: _resetAll,
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Center(
                        child: Text(
                          '전체 초기화',
                          style: AppTheme.bodyStyle(context).copyWith(
                            color: const Color(0xFFD63031),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
          // Stack 상단에 그려 시각은 위에 두되, 터치는 아래 버튼·리스트로 통과시킵니다.
          IgnorePointer(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confetti,
                blastDirectionality: BlastDirectionality.explosive,
                emissionFrequency: 0.08,
                numberOfParticles: 18,
                maxBlastForce: 28,
                minBlastForce: 12,
                gravity: 0.22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
