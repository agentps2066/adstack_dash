import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ChartTile extends StatelessWidget {
  final LineChartData lineChartData;
  const ChartTile({super.key, required this.lineChartData});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Overview: Performance Over All Years',
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.8),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF2196F3),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Metric A',
                      style: TextStyle(
                        color: Colors.black.withValues(alpha: 0.8),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFF9800),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Metric B',
                      style: TextStyle(
                        color: Colors.black.withValues(alpha: 0.8),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Container(
              width: double.infinity,
              height: 250,
              color: const Color.fromARGB(0, 255, 255, 255),
              padding: const EdgeInsets.only(
                left: 12.0,
                right: 24.0,
                top: 24.0,
                bottom: 12.0,
              ),
              child: LineChart(lineChartData),
            ),
          ],
        ),
      ),
    );
  }
}
