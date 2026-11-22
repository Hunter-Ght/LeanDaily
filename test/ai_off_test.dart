import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leandaily/config/features.dart';

import 'support/harness.dart';

/// 无 AI 版：`flutter test --dart-define=LEANDAILY_AI_PHOTO=false test/ai_off_test.dart`。
/// 默认构建（开关为开）时整个文件跳过；其余 AI 相关测试只在开关为开时有意义。
void main() {
  setUpAll(Harness.setUpAll);
  final skip = aiPhotoEnabled ? '仅在无 AI 版构建下运行' : null;

  testWidgets('加号菜单没有拍照记饮食，手动记饮食还在', (tester) async {
    await Harness.pump(tester, tab: 1, empty: true);
    await tester.tap(find.byKey(const ValueKey('log-add')));
    await tester.pumpAndSettle();
    expect(find.text('拍照记饮食'), findsNothing);
    expect(find.text('未设置 AI，可先存照片'), findsNothing);
    for (final label in ['记一组', '记有氧', '搜索 / 手动记饮食', '加蛋白粉']) {
      expect(find.text(label).hitTestable(), findsOneWidget, reason: label);
    }
  }, skip: skip != null);

  testWidgets('我的页没有 AI 入口，页脚不提 AI', (tester) async {
    await Harness.pump(tester, tab: 3);
    expect(find.text('AI 拍照识别'), findsNothing);
    expect(find.textContaining('AI'), findsNothing);
    expect(find.text('备份与高级'), findsOneWidget);
  }, skip: skip != null);

  testWidgets('今日页和快速记饮食没有 AI 入口', (tester) async {
    await Harness.pump(tester, tab: 0);
    expect(find.text('AI拍照记录'), findsNothing);
    expect(find.textContaining('AI'), findsNothing);
  }, skip: skip != null);

  testWidgets('快速记饮食只有搜食物和手动输入', (tester) async {
    await Harness.pump(tester, tab: 1, empty: true);
    await tester.tap(find.byKey(const ValueKey('log-add')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('搜索 / 手动记饮食'));
    await tester.pumpAndSettle();
    expect(find.text('AI拍照识别'), findsNothing);
    expect(find.text('搜食物'), findsOneWidget);
    expect(find.text('手动输入'), findsOneWidget);
  }, skip: skip != null);
}
