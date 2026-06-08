import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:qiu01/main.dart';

void main() {
  testWidgets('App displays correct sections', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Flutter Android 真机运行'), findsOneWidget);
    expect(find.text('小组口号'), findsOneWidget);
    expect(find.text('成员列表'), findsOneWidget);
    expect(find.text('Android 真机运行任务'), findsOneWidget);
    expect(find.text('证据说明'), findsOneWidget);
    expect(find.text('携手并进，共创精彩'), findsOneWidget);
    expect(find.text('组员C - Android 真机任务'), findsOneWidget);
  });

  testWidgets('Android tasks are displayed correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('1. 主电脑配置 Flutter & Android SDK 环境'), findsOneWidget);
    expect(find.text('2. 手机开启“开发者选项”和“USB调试”'), findsOneWidget);
    expect(find.text('8. 用第二部手机拍摄手持真机运行照片'), findsOneWidget);
  });
}