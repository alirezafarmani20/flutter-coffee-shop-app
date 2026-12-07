// Ensures canceling order dialogs leaves values unchanged.
import 'package:coffee_shop_applications/views/widgets/order_widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('canceling address and note dialogs returns safely', (
    tester,
  ) async {
    String? addressResult = 'pending';
    String? noteResult = 'pending';

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Column(
              children: [
                TextButton(
                  onPressed: () async {
                    addressResult = await showDialog<String>(
                      context: context,
                      builder: (_) => const OrderTextInputDialog(
                        title: 'Edit Address',
                        initialValue: 'Jl. Kpg Sutoyo',
                        hintText: 'Street address',
                      ),
                    );
                  },
                  child: const Text('Open address'),
                ),
                TextButton(
                  onPressed: () async {
                    noteResult = await showDialog<String>(
                      context: context,
                      builder: (_) => const OrderTextInputDialog(
                        title: 'Add Note',
                        initialValue: '',
                        hintText: 'Add a note',
                      ),
                    );
                  },
                  child: const Text('Open note'),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open address'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(addressResult, isNull);

    await tester.tap(find.text('Open note'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(noteResult, isNull);
  });
}
