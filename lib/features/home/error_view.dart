import 'package:material_ui/material_ui.dart';
import 'package:smart_home/shared/theme/app_theme.dart';
import 'package:smart_home/shared/widgets/custom_button.dart';

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorView({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48, color: AppColors.error),
          const SizedBox(height: 8),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          SizedBox(
            width: 200,
            child: CustomButton(text: 'Повторити', onPressed: onRetry),
          ),
        ],
      ),
    );
  }
}
