import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Makes the test screen tall enough to show the whole recipe list.
///
/// Lists build only the items that are on screen, so on the default 800x600
/// screen the recipes at the bottom are not built. They cannot be found or
/// tapped until the test scrolls to them.
void useTallScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}
