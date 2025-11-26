import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(const GreenFlowApp());
}

class GreenFlowApp extends StatelessWidget {
  const GreenFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GreenFlow Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF081C15),
        cardColor: const Color(0xFF0C261E),
        primaryColor: const Color(0xFF4CAF50),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0C261E),
        selectedItemColor: Colors.greenAccent,
        unselectedItemColor: Colors.white54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: "Automation"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Hey, Along 👋", style: TextStyle(fontSize: 20)),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.white70),
          SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Temperature Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("KKTM, Petaling Jaya",
                    style: TextStyle(color: Colors.white70)),
                Text("24°C", style: TextStyle(color: Colors.white, fontSize: 18))
              ],
            ),
            const SizedBox(height: 20),

            // Quick Access Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0C261E),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Smart Panel", style: TextStyle(fontSize: 18)),
                  Switch(
                    value: true,
                    onChanged: (val) {},
                    activeColor: Colors.blueAccent,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Energy Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Energy Gain", style: TextStyle(fontSize: 16)),
                Text("Energy Burn", style: TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 150,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: _EnergyChart(color: Colors.greenAccent)),
                  const SizedBox(width: 10),
                  Expanded(child: _EnergyChart(color: Colors.redAccent)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Smart Panel Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0C261E),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text("Greenflow Smart Panel",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 16),
                  CircularPercentIndicator(
                    radius: 60.0,
                    lineWidth: 10.0,
                    percent: 0.45,
                    center: const Text("45%"),
                    progressColor: Colors.greenAccent,
                    backgroundColor: Colors.white12,
                    circularStrokeCap: CircularStrokeCap.round,
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _PowerInfo(label: "Charge", value: "95%"),
                      _PowerInfo(label: "Air Quality", value: "53%"),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Devices
            const Text("Devices", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            const _DeviceTile(
                name: "Greenflow Smart Solar", status: "Added"),
            const _DeviceTile(name: "Greenflow Wind Mill", status: "+ Add"),
            const _DeviceTile(name: "Smart Hydro Flow", status: "+ Add"),
          ],
        ),
      ),
    );
  }
}

class _EnergyChart extends StatelessWidget {
  final Color color;
  const _EnergyChart({required this.color});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            spots: const [
              FlSpot(0, 2),
              FlSpot(1, 2.5),
              FlSpot(2, 3),
              FlSpot(3, 2.8),
              FlSpot(4, 3.4),
              FlSpot(5, 2.9),
            ],
            color: color,
            belowBarData: BarAreaData(
              show: true,
              color: color.withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }
}

class _DeviceTile extends StatelessWidget {
  final String name;
  final String status;

  const _DeviceTile({required this.name, required this.status});

  @override
  Widget build(BuildContext context) {
    final isAdded = status == "Added";
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0C261E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: isAdded ? Colors.greenAccent.withOpacity(0.2) : Colors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(status,
                style: TextStyle(
                    color: isAdded ? Colors.greenAccent : Colors.white)),
          )
        ],
      ),
    );
  }
}

class _PowerInfo extends StatelessWidget {
  final String label;
  final String value;
  const _PowerInfo({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                color: Colors.greenAccent, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}
