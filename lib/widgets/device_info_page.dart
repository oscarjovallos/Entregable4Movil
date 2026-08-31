import 'dart:io' show Platform;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

/// Página que consume datos reales del hardware/sistema operativo usando
/// device_info_plus: modelo, marca, versión de SO, si es un dispositivo
/// físico o un emulador, etc.
class DeviceInfoPage extends StatefulWidget {
  const DeviceInfoPage({super.key});

  @override
  State<DeviceInfoPage> createState() => _DeviceInfoPageState();
}

class _DeviceInfoPageState extends State<DeviceInfoPage> {
  final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();
  Map<String, String> _data = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadDeviceInfo();
  }

  Future<void> _loadDeviceInfo() async {
    setState(() => _loading = true);
    Map<String, String> info = {};
    try {
      if (kIsWeb) {
        final webInfo = await _deviceInfoPlugin.webBrowserInfo;
        info = {
          'Navegador': webInfo.browserName.name,
          'Plataforma': webInfo.platform ?? 'Desconocida',
        };
      } else if (Platform.isAndroid) {
        final androidInfo = await _deviceInfoPlugin.androidInfo;
        info = {
          'Modelo': androidInfo.model,
          'Marca': androidInfo.brand,
          'Fabricante': androidInfo.manufacturer,
          'Versión Android': androidInfo.version.release,
          'SDK': androidInfo.version.sdkInt.toString(),
          'Tipo': androidInfo.isPhysicalDevice ? 'Dispositivo físico' : 'Emulador',
        };
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfoPlugin.iosInfo;
        info = {
          'Nombre': iosInfo.name,
          'Modelo': iosInfo.model,
          'Sistema': '${iosInfo.systemName} ${iosInfo.systemVersion}',
          'Tipo': iosInfo.isPhysicalDevice ? 'Dispositivo físico' : 'Emulador',
        };
      } else {
        info = {'Plataforma': 'Sin información detallada disponible'};
      }
    } catch (e) {
      info = {'Error': e.toString()};
    }
    if (!mounted) return;
    setState(() {
      _data = info;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: _loadDeviceInfo,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _data.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final key = _data.keys.elementAt(index);
          final value = _data[key]!;
          return ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(key, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(value),
          );
        },
      ),
    );
  }
}
