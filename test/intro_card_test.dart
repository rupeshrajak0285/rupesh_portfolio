import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rupesh_portfolio/core/theme/app_theme.dart';
import 'package:rupesh_portfolio/core/utils/linkedin_url.dart';
import 'package:rupesh_portfolio/presentation/widgets/intro_card.dart';

void main() {
  test('LinkedIn links', () {
    for (final s in ['linkedin.com/in/asha', ' https://in.linkedin.com/in/asha/?a=1#x', 'WWW.LinkedIn.com/in/asha/details']) {
      expect(LinkedInUrl.normalize(s), 'https://www.linkedin.com/in/asha', reason: s);
    }
    expect(LinkedInUrl.normalize('linkedin.com/in/आशा'), startsWith('https://www.linkedin.com/in/%E0'));
    for (final s in ['', 'asha', 'evil.com/linkedin.com/in/asha', 'https://linkedin.com.evil.com/in/a', 'linkedin.com/in/%FF', 'linkedin.com/company/x']) {
      expect(LinkedInUrl.normalize(s), isNull, reason: s);
    }
    expect(LinkedInUrl.stored('javascript:alert(1)'), isNull);
    // The rules hold the same pattern, with backslashes doubled.
    expect(File('firestore.rules').readAsStringSync().replaceAll(r'\\', r'\'), contains(LinkedInUrl.pattern.pattern));
  });

  for (final size in const [Size(320, 568), Size(390, 320), Size(1280, 720)]) {
    testWidgets('open, validate, retry, send @${size.width.toInt()}x${size.height.toInt()}', (t) async {
      t.view.physicalSize = size;
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final calls = <(String, String?)>[];
      var ok = false, sent = 0, closed = 0;
      await t.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(
          body: Stack(children: [
            Positioned(
              left: 24,
              right: 88,
              bottom: 24,
              child: IntroCard(
                startOpen: false,
                onSend: (n, l) async {
                  calls.add((n, l));
                  return ok;
                },
                onSent: () => sent++,
                onClose: () => closed++,
              ),
            ),
          ]),
        ),
      ));
      await t.tap(find.text('Visiting? Say hello'));
      await t.pumpAndSettle();

      Future<void> send() async {
        await t.ensureVisible(find.text('Send'));
        await t.tap(find.text('Send'));
        await t.pumpAndSettle();
      }

      await send();
      expect(find.text('Required'), findsOneWidget);
      await t.enterText(find.byType(TextField).first, ' Asha ');
      await t.enterText(find.byType(TextField).last, 'nope');
      await send();
      expect(calls, isEmpty);
      await t.enterText(find.byType(TextField).last, 'linkedin.com/in/asha');
      await send();
      expect(find.text('Could not send. Please try again.'), findsOneWidget);
      expect(sent, 0);
      ok = true;
      await send();
      expect(calls.last, ('Asha', 'https://www.linkedin.com/in/asha'));
      expect(find.text('Thank you!'), findsOneWidget);
      expect(sent, 1);
      await t.tap(find.byTooltip('Close'));
      expect(closed, 1);
      expect(t.takeException(), isNull);
    });
  }
}
