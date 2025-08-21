import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class SimpleSalesChart extends StatelessWidget {
  final List<Map<String, dynamic>> salesData;

  const SimpleSalesChart({Key? key, required this.salesData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: BarChart(
        BarChartData(
          barGroups: salesData
              .asMap()
              .map(
                (index, data) => MapEntry(
                  index,
                  BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: data['sales'].toDouble(),
                        color: Colors.blue,
                        width: 20,
                      ),
                    ],
                  ),
                ),
              )
              .values
              .toList(),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < salesData.length) {
                    return Text(salesData[index]['category']);
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text('\$${value.toInt()}');
                },
              ),
            ),
          ),
          gridData: FlGridData(show: true),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }
}
