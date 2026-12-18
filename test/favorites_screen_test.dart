// The SDK deprecates this library but does not bundle its suggested replacement.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rasa/screens/favorites_screen.dart';
import 'package:rasa/services/favorites_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'shows the persisted favorite count and updates when it changes',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await FavoritesStorage.init();

      await tester.pumpWidget(const MaterialApp(home: FavoritesScreen()));
      expect(find.text('Your favorites 0'), findsOneWidget);

      await FavoritesStorage.toggle('52772');
      await tester.pump();
      expect(find.text('Your favorites 1'), findsOneWidget);

      await FavoritesStorage.init();
      await tester.pump();
      expect(find.text('Your favorites 1'), findsOneWidget);

      await FavoritesStorage.toggle('52772');
      await tester.pump();
      expect(find.text('Your favorites 0'), findsOneWidget);
    },
  );
}
