import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../core/theme.dart';
import '../widgets/neumorphic_container.dart';
import '../models/sensor_data.dart';
import '../services/sensor_service.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final SensorService _sensorService = SensorService();
  final List<SensorData> _history = [];
  static const int _maxHistory = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 32),
              StreamBuilder<SensorData>(
                stream: _sensorService.getSensorDataStream(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    final data = snapshot.data!;
                    if (_history.isEmpty || _history.last.timestamp != data.timestamp) {
                      _history.add(data);
                      if (_history.length > _maxHistory) _history.removeAt(0);
                    }

                    return Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _buildDataCard(
                                'Temperature',
                                '${data.temperature.toStringAsFixed(1)}°C',
                                Icons.thermostat,
                                Colors.orange,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildDataCard(
                                'Humidity',
                                '${data.humidity.toStringAsFixed(1)}%',
                                Icons.water_drop,
                                Colors.blue,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        _buildChartSection('Temperature History', _getTemperatureSpots()),
                        const SizedBox(height: 32),
                        _buildChartSection('Humidity History', _getHumiditySpots()),
                      ],
                    );
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ESP32 Monitor',
          style: Theme.of(context).textTheme.displayLarge,
        ),
        Text(
          'Real-time climate data',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.text.withOpacity(0.6),
              ),
        ),
      ],
    );
  }

  Widget _buildDataCard(String title, String value, IconData icon, Color color) {
    return NeumorphicContainer(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 16),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: AppColors.accent,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartSection(String title, List<FlSpot> spots) {
    return NeumorphicContainer(
      padding: const EdgeInsets.all(20),
      height: 250,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: AppColors.accent,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.accent.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<FlSpot> _getTemperatureSpots() {
    return _history.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.temperature);
    }).toList();
  }

  List<FlSpot> _getHumiditySpots() {
    return _history.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.humidity);
    }).toList();
  }
}
