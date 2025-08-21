import 'package:amazone_clonee/features/admin/models/sales.dart';
import 'package:amazone_clonee/features/admin/services/admin_services.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  final AdminServices adminServices = AdminServices();
  int totalSales = 0;
  List<Sales> earnings = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAnalyticsData();
  }

  Future<void> _loadAnalyticsData() async {
    try {
      final earningData = await adminServices.getEarnings(context);

      setState(() {
        if (earningData.isNotEmpty) {
          totalSales = earningData['totalEarnings'] ?? 0;
          earnings = earningData['sales'] ?? [];
        } else {
          // Fallback to demo data if no data received
          earnings = _getDemoData();
          totalSales = earnings.fold(
            0,
            (sum, item) => sum + item.earning.toInt(),
          );
        }
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        earnings = _getDemoData();
        totalSales = earnings.fold(
          0,
          (sum, item) => sum + item.earning.toInt(),
        );
        isLoading = false;
      });
    }
  }

  List<Sales> _getDemoData() {
    return [
      Sales('Electronics', 12500),
      Sales('Fashion', 8900),
      Sales('Home', 6700),
      Sales('Books', 4300),
      Sales('Sports', 3200),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sales Analytics')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadAnalyticsData,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSummaryCard(),
                    const SizedBox(height: 20),
                    _buildEarningsChart(),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSummaryCard() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Total Earnings',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${totalSales.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Last updated: ${DateTime.now().toString().substring(0, 16)}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEarningsChart() {
    return SizedBox(
      height: 300,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: earnings.isEmpty
              ? 100
              : (earnings
                        .map((e) => e.earning)
                        .reduce((a, b) => a > b ? a : b) *
                    1.2),
          barGroups: earnings.asMap().entries.map((entry) {
            final index = entry.key;
            final sale = entry.value;
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: sale.earning.toDouble(),
                  color: _getCategoryColor(sale.label),
                  width: 22,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
              showingTooltipIndicators: [0],
            );
          }).toList(),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < earnings.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        earnings[index].label,
                        style: const TextStyle(fontSize: 10),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }
                  return const Text('');
                },
                reservedSize: 42,
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) {
                  return Text(
                    '\$${value.toInt()}',
                    style: const TextStyle(fontSize: 10),
                  );
                },
              ),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          gridData: const FlGridData(
            show: true,
            drawHorizontalLine: true,
            drawVerticalLine: false,
          ),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Electronics':
        return Colors.blueAccent;
      case 'Fashion':
        return Colors.pinkAccent;
      case 'Home':
        return Colors.orangeAccent;
      case 'Books':
        return Colors.greenAccent;
      case 'Sports':
        return Colors.purpleAccent;
      default:
        return Colors.grey;
    }
  }
}
