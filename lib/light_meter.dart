import 'dart:async';

import 'package:flutter/material.dart';
import 'package:light_sensor/light_sensor.dart';

class LightMeter extends StatefulWidget {
  const LightMeter({super.key});

  @override
  State<LightMeter> createState() => _LightMeterState();
}

class _LightMeterState extends State<LightMeter> {
  int _luxValue = 0;
  StreamSubscription<int>? _subscription;

  @override
  void initState() {
    super.initState();
    _startListening();
  }

  Future<void> _startListening() async {
    try {
      final hasSensor = await LightSensor.hasSensor();
      if (hasSensor) {
        _subscription = LightSensor.luxStream().listen((lux) {
          setState(() => _luxValue = lux);
        });
      } else {
        setState(() => _luxValue = 0);
      }
    } catch (_) {
      setState(() => _luxValue = 0);
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  String getLightStatus(int lux) {
    if (lux < 10) return 'VERY DARK (indoor)';
    if (lux < 500) return 'MODERATE (indoor)';
    return 'BRIGHT (outdoor)';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = _luxValue < 50;

    return Scaffold(
      backgroundColor: isDark ? Colors.black87 : Colors.white,
      appBar: AppBar(title: const Text('Light Meter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lightbulb,
              size: 100,
              color: isDark ? Colors.grey : Colors.orangeAccent,
            ),
            const SizedBox(height: 20),
            Text(
              '$_luxValue LUX',
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            Text(
              getLightStatus(_luxValue),
              style: TextStyle(
                fontSize: 24,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
