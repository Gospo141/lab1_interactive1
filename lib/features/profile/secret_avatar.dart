import 'package:material_ui/material_ui.dart';
import 'package:my_flashlight_plugin/my_flashlight_plugin.dart';
import 'package:smart_home/shared/widgets/snack.dart';

class SecretAvatar extends StatelessWidget {
  const SecretAvatar({super.key});

  Future<void> _toggle(BuildContext context) async {
    try {
      final isOn = await MyFlashlightPlugin.toggle();
      if (context.mounted) {
        showSnack(
          context,
          isOn ? 'Ліхтарик увімкнено' : 'Ліхтарик вимкнено',
          isError: false,
        );
      }
    } on FlashlightException catch (e) {
      if (context.mounted) showSnack(context, e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () => _toggle(context),
      child: const CircleAvatar(
        radius: 48,
        child: Icon(Icons.person, size: 48),
      ),
    );
  }
}
