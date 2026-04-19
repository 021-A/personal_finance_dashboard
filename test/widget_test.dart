import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:personal_finance_dashboard/main.dart';
import 'package:personal_finance_dashboard/providers/transaction_provider.dart';

void main() {
  testWidgets('App loads and shows Dashboard with FAB', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<TransactionsProvider>(
        create: (_) => TransactionsProvider(),
        child: const PersonalFinanceApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsWidgets);
  });
}
