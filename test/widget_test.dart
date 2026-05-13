import 'package:flutter_test/flutter_test.dart';
import 'package:x_note/script/ui_tools.dart';

void main() {
  test('dateSummarizer formats Gregorian dates', () {
    expect(
      UiTools.dateSummarizer('2026-05-09T08:30:00.000', 'en'),
      'May 9',
    );
  });

  test('dateSummarizer formats Jalali dates for Persian locale', () {
    expect(
      UiTools.dateSummarizer('2026-05-09T08:30:00.000', 'fa'),
      'ثور 19',
    );
  });
}
