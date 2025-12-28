import 'package:flutter/material.dart';

import 'explorer_tool.dart';
import 'light_meter.dart';
import 'motion_tracker.dart';

void main() {
  runApp(const SensorLabApp());
}

class SensorLabApp extends StatelessWidget {
  const SensorLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sensor Lab',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sensor Lab'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.vibration),
            title: const Text('Motion Tracker'),
            subtitle: const Text('Count shakes using the user accelerometer.'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const MotionTracker()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.explore),
            title: const Text('Explorer Tool'),
            subtitle: const Text('GPS location + compass heading.'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ExplorerTool()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.lightbulb),
            title: const Text('Light Meter'),
            subtitle: const Text('Measure ambient light in lux.'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LightMeter()),
              );
            },
          ),
        ],
      ),
    );
  }
}
