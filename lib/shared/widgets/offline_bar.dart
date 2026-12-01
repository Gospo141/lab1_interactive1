import 'package:material_ui/material_ui.dart';
import 'package:smart_home/shared/theme/app_theme.dart';

// Червона плашка про відсутність інтернету
class OfflineBar extends StatelessWidget {
  const OfflineBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.error,
      padding: const EdgeInsets.symmetric(
        vertical: 8,
        horizontal: AppSizes.padding,
      ),
      child: const Text(
        'Немає підключення до інтернету. Режим обмеженої функціональності',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}
