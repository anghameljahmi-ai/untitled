import 'package:flutter/material.dart';
import 'package:untitled/services.dart';

class BatteryScreen extends StatefulWidget {
  const BatteryScreen({super.key});

  @override
  State<BatteryScreen> createState() => _BatteryScreenState();
}

class _BatteryScreenState extends State<BatteryScreen> {
  final service = BatteryService();
  String batteryLevel = 'Unknown';

  Future<void> loadBattery() async {
    try {
      final level = await service.getBatteryLevel();
      if (!mounted) return;
      setState(() {
        batteryLevel = '$level%';
      });
    } catch (e) {
      debugPrint('BATTERY ERROR: $e');
      if (!mounted) return;
      setState(() {
        batteryLevel = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Battery Information'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Battery Level: $batteryLevel',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: loadBattery,
              child: const Text('Get Battery Level'),
            ),
          ],
        ),
      ),
    );
  }
}