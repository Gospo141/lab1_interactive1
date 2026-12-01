import 'package:material_ui/material_ui.dart';

// Діалог підтвердження. Повертає true, якщо користувач натиснув "Так"
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String text,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(text),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Скасувати'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Так'),
        ),
      ],
    ),
  );
  return result ?? false;
}
