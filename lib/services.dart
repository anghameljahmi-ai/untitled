import 'package:flutter/services.dart';
class BatteryService {
  static const channel = MethodChannel(
    'com.example.untitled/battery',
  );



  Future<int> getBatteryLevel() async {

    try {

      final int level = await channel.invokeMethod(
        'getBatteryLevel',
      );

      return level;

    } on PlatformException catch (e) {

      throw Exception(e.message);

    }
  }
}