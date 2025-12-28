import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class MotionTracker extends StatefulWidget {
  const MotionTracker({super.key});

  @override
  State<MotionTracker> createState() => _MotionTrackerState();
}

class _MotionTrackerState extends State<MotionTracker> {
  static const double _shakeThreshold = 15.0;
  static const int _debounceMs = 500;

  int _shakeCount = 0;
  double _currentAcceleration = 0.0;
  Color _bgColor = Colors.blueGrey;
  DateTime _lastShakeTime = DateTime.fromMillisecondsSinceEpoch(0);
  StreamSubscription<UserAccelerometerEvent>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = userAccelerometerEventStream().listen(_onEvent);
  }

  void _onEvent(UserAccelerometerEvent event) {
    final acceleration =
        sqrt(event.x * event.x + event.y * event.y + event.z * event.z);
    final now = DateTime.now();
    final shouldCount = acceleration > _shakeThreshold &&
        now.difference(_lastShakeTime).inMilliseconds > _debounceMs;

    setState(() {
      _currentAcceleration = acceleration;
      if (shouldCount) {
        _lastShakeTime = now;
        _shakeCount++;
        _bgColor =
            Colors.primaries[Random().nextInt(Colors.primaries.length)];
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        title: const Text('Motion Tracker - Shake to Count'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.vibration, size: 80, color: Colors.white),
            const SizedBox(height: 20),
            Text(
              'SHAKE COUNT: $_shakeCount',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Current acceleration:\n${_currentAcceleration.toStringAsFixed(2)} m/s^2',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
