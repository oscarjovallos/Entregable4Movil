import 'dart:async';

import 'package:battery_plus/battery_plus.dart';
import 'package:flutter/material.dart';

/// Página que consume datos reales del hardware: nivel de batería y estado
/// de carga, usando el paquete battery_plus. Se suscribe a
/// onBatteryStateChanged para reflejar cambios en tiempo real (por ejemplo
/// al conectar/desconectar el cargador).
class BatteryPage extends StatefulWidget {
  const BatteryPage({super.key});

  @override
  State<BatteryPage> createState() => _BatteryPageState();
}

class _BatteryPageState extends State<BatteryPage> {
  final Battery _battery = Battery();

  int? _batteryLevel;
  BatteryState _batteryState = BatteryState.unknown;
  StreamSubscription<BatteryState>? _subscription;

  @override
  void initState() {
    super.initState();
    _loadBatteryLevel();
    _subscription = _battery.onBatteryStateChanged.listen((state) {
      setState(() => _batteryState = state);
      _loadBatteryLevel();
    });
  }

  Future<void> _loadBatteryLevel() async {
    final level = await _battery.batteryLevel;
    if (!mounted) return;
    setState(() => _batteryLevel = level);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  IconData get _stateIcon {
    switch (_batteryState) {
      case BatteryState.charging:
        return Icons.battery_charging_full;
      case BatteryState.full:
        return Icons.battery_full;
      case BatteryState.discharging:
        return Icons.battery_std;
      case BatteryState.connectedNotCharging:
        return Icons.battery_unknown;
      case BatteryState.unknown:
        return Icons.battery_unknown;
    }
  }

  String get _stateLabel {
    switch (_batteryState) {
      case BatteryState.charging:
        return 'Cargando';
      case BatteryState.full:
        return 'Batería completa';
      case BatteryState.discharging:
        return 'Descargando';
      case BatteryState.connectedNotCharging:
        return 'Conectada, sin cargar';
      case BatteryState.unknown:
        return 'Estado desconocido';
    }
  }

  @override
  Widget build(BuildContext context) {
    final level = _batteryLevel;

    return RefreshIndicator(
      onRefresh: _loadBatteryLevel,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 24),
          Center(
            child: Column(
              children: [
                Icon(
                  _stateIcon,
                  size: 96,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  level == null ? 'Cargando...' : '$level%',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 8),
                Text(_stateLabel, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 24),
                if (level != null)
                  SizedBox(
                    width: 260,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: level / 100,
                        minHeight: 10,
                      ),
                    ),
                  ),
                const SizedBox(height: 24),
                TextButton.icon(
                  onPressed: _loadBatteryLevel,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Actualizar'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
