import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_parlat/oyun_parlat.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(parlatConfig.title.length, 33);
    expect(parlatConfig.tagline.length, 33);
    for (final s in parlatConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(parlatConfig.gameId, parlatId);
    expect(parlatRules.gameId, parlatId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(parlatRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: parlatId, optionalMechanics: parlatRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(parlatRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
