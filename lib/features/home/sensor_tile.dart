import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_home/blocs/sensor/sensor_cubit.dart';
import 'package:smart_home/shared/widgets/sensor_card.dart';

class SensorTile extends StatelessWidget {
  const SensorTile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensorCubit, SensorState>(
      builder: (context, state) {
        return SensorCard(
          title: 'Температура (MQTT)',
          value: state.value == null ? '--' : '${state.value} °C',
          icon: Icons.thermostat,
          subtitle: state.connected
              ? 'Підключено до брокера'
              : 'Очікування даних / немає зʼєднання',
        );
      },
    );
  }
}
