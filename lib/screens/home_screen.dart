import 'package:flutter/material.dart';
import '../widgets/battery_page.dart';
import '../widgets/device_info_page.dart';
import '../widgets/summary_page.dart';

/// Punto central de la navegación responsiva.
///
/// Usa [LayoutBuilder] para medir el ancho disponible:
/// - Si el ancho es menor al breakpoint -> NavigationBar (abajo, para pantallas angostas).
/// - Si el ancho es mayor o igual al breakpoint -> NavigationRail (al costado, para pantallas anchas).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Breakpoint típico usado por Material 3 para distinguir móvil de tablet/escritorio.
  static const double _breakpoint = 700.0;

  static const List<_Destination> _destinations = [
    _Destination(
      label: 'Resumen',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
    ),
    _Destination(
      label: 'Batería',
      icon: Icons.battery_std_outlined,
      selectedIcon: Icons.battery_full,
    ),
    _Destination(
      label: 'Dispositivo',
      icon: Icons.phone_android_outlined,
      selectedIcon: Icons.phone_android,
    ),
  ];

  static final List<Widget> _pages = [
    const SummaryPage(),
    const BatteryPage(),
    const DeviceInfoPage(),
  ];

  void _onDestinationSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth >= _breakpoint;

        if (isWide) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _onDestinationSelected,
                  labelType: NavigationRailLabelType.all,
                  leading: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Icon(Icons.sensors, size: 32),
                  ),
                  destinations: _destinations
                      .map(
                        (d) => NavigationRailDestination(
                          icon: Icon(d.icon),
                          selectedIcon: Icon(d.selectedIcon),
                          label: Text(d.label),
                        ),
                      )
                      .toList(),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: _pages[_selectedIndex]),
              ],
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(title: Text(_destinations[_selectedIndex].label)),
          body: _pages[_selectedIndex],
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onDestinationSelected,
            destinations: _destinations
                .map(
                  (d) => NavigationDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: d.label,
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}

class _Destination {
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  const _Destination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });
}
