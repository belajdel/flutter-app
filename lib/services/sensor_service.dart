import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../models/sensor_data.dart';

class SensorService {
  final String baseUrl;
  final bool useMockData;

  SensorService({
    this.baseUrl = 'http://esp32.local',
    this.useMockData = true,
  });

  Future<SensorData> fetchCurrentData() async {
    if (useMockData) {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));
      return SensorData(
        temperature: 20 + Random().nextDouble() * 10, // 20-30 range
        humidity: 40 + Random().nextDouble() * 30,    // 40-70 range
        timestamp: DateTime.now(),
      );
    }

    try {
      final response = await http.get(Uri.parse('$baseUrl/data'));
      if (response.statusCode == 200) {
        return SensorData.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load sensor data');
      }
    } catch (e) {
      throw Exception('Error connecting to ESP32: $e');
    }
  }

  Stream<SensorData> getSensorDataStream() async* {
    while (true) {
      yield await fetchCurrentData();
      await Future.delayed(const Duration(seconds: 2));
    }
  }
}
