import 'package:flutter/material.dart';

/// Página de resumen. Además de la navegación (NavigationBar/NavigationRail),
/// esta página también se adapta al ancho de pantalla usando MediaQuery:
/// cambia el número de columnas de la grilla según el espacio disponible.
class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width >= 900 ? 3 : (width >= 600 ? 2 : 1);

    final cards = [
      const _SummaryCard(
        icon: Icons.battery_charging_full,
        title: 'Batería',
        description: 'Consulta el nivel y el estado de carga del dispositivo en tiempo real.',
        color: Colors.green,
      ),
      const _SummaryCard(
        icon: Icons.phone_android,
        title: 'Dispositivo',
        description: 'Modelo, marca y versión del sistema operativo del dispositivo.',
        color: Colors.blue,
      ),
      const _SummaryCard(
        icon: Icons.aspect_ratio,
        title: 'Diseño adaptativo',
        description:
            'La interfaz cambia entre NavigationBar (pantallas angostas) y '
            'NavigationRail (pantallas anchas) usando LayoutBuilder.',
        color: Colors.deepPurple,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.count(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 1.3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: cards,
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _SummaryCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 36, color: color),
            const SizedBox(height: 12),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(description, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
