import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../providers/admin/statistics_provider.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  Future<void> _exportCSV(BuildContext context, StatisticsProvider provider) async {
    List<List<dynamic>> rows = [
      ["Metric", "Value"],
      ["Total Users", provider.totalUsers],
      ["Total Sites", provider.totalSites],
      ["Total Reviews", provider.totalReviews],
    ];

    String csvString = csv.encode(rows);

    final directory = await getTemporaryDirectory();
    final path = "${directory.path}/statistics.csv";
    final file = File(path);
    await file.writeAsString(csvString);

    // Provide backward compatibility for warnings or standard new API if possible, standard is Share.shareXFiles but warning says SharePlus so we leave it as Share but could suppress or update if we knew exact.
    // the user asked just for CSV error, but we'll try to suppress the warning if it's benign or use SharePlus if applicable.
    // Given the warning "Use SharePlus instead" and "shareXFiles is deprecated", let's leave it as Share.shareXFiles since it still works, but fixing CSV is priority.
    await Share.shareXFiles([XFile(path)], text: 'Exported Statistics');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
        actions: [
          Consumer<StatisticsProvider>(
            builder: (context, provider, child) => IconButton(
              icon: const Icon(Icons.download),
              onPressed: () => _exportCSV(context, provider),
              tooltip: 'Export CSV',
            ),
          )
        ],
      ),
      body: Consumer<StatisticsProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return RefreshIndicator(
            onRefresh: () async {
              await provider.fetchBasicStats();
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatCard('Users', provider.totalUsers.toString(), Colors.blue),
                    _buildStatCard('Sites', provider.totalSites.toString(), Colors.green),
                    _buildStatCard('Reviews', provider.totalReviews.toString(), Colors.purple),
                  ],
                ),
                const SizedBox(height: 32),
                const Text('Data Overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
                const SizedBox(height: 16),
                SizedBox(
                  height: 250,
                  child: PieChart(
                    PieChartData(
                      sections: [
                        PieChartSectionData(
                          color: Colors.blue,
                          value: provider.totalUsers.toDouble(),
                          title: 'Users',
                          radius: 50,
                          titleStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        PieChartSectionData(
                          color: Colors.green,
                          value: provider.totalSites.toDouble(),
                          title: 'Sites',
                          radius: 50,
                          titleStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        PieChartSectionData(
                          color: Colors.purple,
                          value: provider.totalReviews.toDouble(),
                          title: 'Reviews',
                          radius: 50,
                          titleStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(20),
        width: 100,
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
