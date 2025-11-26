import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'sign_in_project.dart';
import 'actuator_project.dart';

class SensorProjectPage extends StatefulWidget {
  const SensorProjectPage({super.key});

  @override
  State<SensorProjectPage> createState() => _SensorProjectPageState();
}

class _SensorProjectPageState extends State<SensorProjectPage> {

  final DatabaseReference _dbRef = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: 'https://iot-app-e1425-default-rtdb.asia-southeast1.firebasedatabase.app',
  ).ref();

  // Variables -----------------------------
  String distanceValue = '0';
  String phValue = '0';
  String soilValue = '0';

  // Subscriptions -------------------------
  late StreamSubscription<DatabaseEvent> _distanceSub;
  late StreamSubscription<DatabaseEvent> _phSub;
  late StreamSubscription<DatabaseEvent> _soilSub;

  @override
  void initState() {
    super.initState();
    _readFirebase();
  }

  // Read data from Firebase ----------------
  void _readFirebase() {
    _distanceSub = _dbRef.child('Sensors/distance').onValue.listen((event) {
      if (!mounted) return;
      setState(() {
        distanceValue = event.snapshot.value.toString();
      });
    });

    _phSub = _dbRef.child('Sensors/pH').onValue.listen((event) {
      if (!mounted) return;
      setState(() {
        phValue = event.snapshot.value.toString();
      });
    });

    _soilSub = _dbRef.child('Sensors/soil').onValue.listen((event) {
      if (!mounted) return;
      setState(() {
        soilValue = event.snapshot.value.toString();
      });
    });
  }

  // Dispose subscriptions -----------------
  @override
  void dispose() {
    _distanceSub.cancel();
    _phSub.cancel();
    _soilSub.cancel();
    super.dispose();
  }

  // Log Out Function ----------------------
  Future<void> _logOut() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SignInProject()),
    );
  }

  // UI ------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sensor Monitoring'),
        centerTitle: true,
        backgroundColor: const Color(0xFFC887E4),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Log Out',
            onPressed: _logOut,
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF7997F6),
              Color(0xFF69C0CC),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Distance card
              _sensorCard(
                icon: Icons.water,
                title: 'Water Level (Ultrasonic)',
                value: '$distanceValue cm',
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _sensorCard(
                      icon: Icons.science,
                      title: 'pH Level',
                      value: phValue,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _sensorCard(
                      icon: Icons.grass,
                      title: 'Soil Moisture',
                      value: soilValue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const SizedBox(height: 30),
              // Switch to Actuator Page
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.settings_remote),
                  label: const Text('Go to Actuator Control'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ActuatorProjectPage()),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable card widget ------------------
  Widget _sensorCard({required IconData icon, required String title, required String value}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
        child: Column(
          children: [
            Icon(icon, size: 55, color: Colors.cyan),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
