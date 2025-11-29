import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MomWatchApp());
}

class MomWatchApp extends StatelessWidget {
  const MomWatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MomWatch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        primaryColor: const Color(0xFF6C9EE8),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        primaryColor: const Color(0xFF6C9EE8),
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const LoginScreen(),
    );
  }
}

// ====================== LOGIN SCREEN ======================
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.favorite, size: 80, color: Color(0xFF6C9EE8)),
              const SizedBox(height: 20),
              const Text(
                'MomWatch',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 60),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const DashboardScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C9EE8),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  minimumSize: const Size(double.infinity, 56),
                ),
                child: const Text('Login', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const DashboardScreen()),
                  );
                },
                child: const Text('Continue as Guest →'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ====================== DASHBOARD SCREEN ======================
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  final List<Map<String, dynamic>> vitals = const [
    {'title': 'Heart Rate', 'value': '87', 'unit': 'bpm', 'status': 'normal', 'icon': Icons.favorite},
    {'title': 'Blood Pressure', 'value': '115/76', 'unit': 'mmHg', 'status': 'normal', 'icon': Icons.monitor_heart},
    {'title': 'SpO₂', 'value': '98', 'unit': '%', 'status': 'good', 'icon': Icons.air},
    {'title': 'Temperature', 'value': '36.6', 'unit': '°C', 'status': 'normal', 'icon': Icons.thermostat},
    {'title': 'eGFR', 'value': '68', 'unit': 'mL/min', 'status': 'warning', 'icon': Icons.water_drop},
    {'title': 'Potassium', 'value': '4.8', 'unit': 'mmol/L', 'status': 'warning', 'icon': Icons.science},
    {'title': 'Creatinine', 'value': '1.4', 'unit': 'mg/dL', 'status': 'alert', 'icon': Icons.biotech},
    {'title': 'Sodium', 'value': '138', 'unit': 'mmol/L', 'status': 'normal', 'icon': Icons.grain},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mom\'s Health'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(radius: 50, backgroundImage: NetworkImage('https://i.imgur.com/8b1l3eN.png')),
          const SizedBox(height: 12),
          const Text('Mom', textAlign: TextAlign.center, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const Text('Last updated: Today 9:41 AM', textAlign: TextAlign.center),
          const SizedBox(height: 32),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: vitals.length,
            itemBuilder: (context, i) {
              final v = vitals[i];
              Color color = Colors.green;
              if (v['status'] == 'warning') color = Colors.orange;
              if (v['status'] == 'alert') color = Colors.red;
              return Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(vital: v)));
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(v['icon'], size: 36, color: color),
                        const SizedBox(height: 8),
                        Text(v['title'], style: const TextStyle(fontSize: 14)),
                        const SizedBox(height: 8),
                        Text(v['value'], style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
                        Text(v['unit'], style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AddReadingScreen()));
            },
            icon: const Icon(Icons.add),
            label: const Text('Add New Reading'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Trends'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Alerts'),
        ],
      ),
    );
  }
}

// ====================== VITAL DETAIL SCREEN ======================
class DetailScreen extends StatelessWidget {
  final Map<String, dynamic> vital;
  const DetailScreen({super.key, required this.vital});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(vital['title'])),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(vital['value'], style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold)),
            Text(vital['unit'], style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 40),
            const Text('Last 7 Days', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        const FlSpot(0, 3), FlSpot(1, vital['title'] == 'Heart Rate' ? 4.2 : 3.8),
                        const FlSpot(2, 4), const FlSpot(3, 3.5), const FlSpot(4, 4.5),
                        const FlSpot(5, 3.9), const FlSpot(6, 4.1),
                      ],
                      isCurved: true,
                      color: Colors.blue,
                      dotData: const FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer
