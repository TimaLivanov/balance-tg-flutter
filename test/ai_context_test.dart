import 'package:flutter_test/flutter_test.dart';

import 'package:balance_tg_flutter/models/app_state.dart';
import 'package:balance_tg_flutter/state/app_controller.dart';

void main() {
  test('контекст ИИ это объект с актуальными деньгами', () {
    final controller = AppController();
    final today = DateTime.now().toIso8601String().substring(0, 10);

    controller.state.cats.add(Category(id: 'food', name: 'Продукты'));
    controller.state.history.add(
      Entry(
        id: 'ai-ctx-1',
        type: 'day',
        date: today,
        income: 5000,
        expenses: const {'food': 1000},
        debtPays: const {},
        savings: const {},
        savSpend: const {},
        autoItems: const [],
        autoMk: const [],
      ),
    );
    controller.commit();

    final context = controller.buildAiContext();

    expect(context, isA<Map<String, dynamic>>());
    expect(context['today'], today);
    expect(context['balance'], 4000);
    expect((context['income'] as Map)['allTime'], 5000);
    expect((context['expenses'] as Map)['allTime'], 1000);
    expect((context['expenses'] as Map)['byCategory'], isNotEmpty);
    expect(context['recentOperations'], isNotEmpty);

    controller.dispose();
  });
}
