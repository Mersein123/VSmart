import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vsmart/main.dart';
import 'package:vsmart/theme/vsmart_theme.dart';

void main() {
  testWidgets('ProfileSetup displays the VSmart welcome', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: VSmartTheme.light,
        home: ProfileSetupScreen(onCreate: (name, role) async {}),
      ),
    );

    expect(find.text('Bienvenue sur VSmart'), findsOneWidget);
    expect(find.text('Personne accompagnée'), findsOneWidget);
    expect(find.text('Tuteur'), findsOneWidget);
    expect(find.text('Créer mon profil'), findsOneWidget);
  });

  test('VSmart theme uses navy and yellow branding', () {
    expect(VSmartTheme.navy, isNot(equals(VSmartTheme.yellow)));
  });
}
