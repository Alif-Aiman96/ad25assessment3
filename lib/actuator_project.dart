import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class ActuatorProjectPage extends StatefulWidget {
  const ActuatorProjectPage({super.key});

  @override
  State<ActuatorProjectPage> createState() => _ActuatorProjectPageState();
}

class _ActuatorProjectPageState extends State<ActuatorProjectPage> {
  late DatabaseReference _dbRef;
  late FirebaseApp _firebaseApp;

  // Switch variables (UI reflects physical pump)
  bool pump1 = false; // true = ON, false = OFF
  bool pump2 = false;
  bool autoMode = true; // true = AUTO mode active

  // Stream subscriptions
  StreamSubscription<DatabaseEvent>? _pump1Sub;
  StreamSubscription<DatabaseEvent>? _pump2Sub;
  StreamSubscription<DatabaseEvent>? _pump1ModeSub;
  StreamSubscription<DatabaseEvent>? _pump2ModeSub;

  @override
  void initState() {
    super.initState();
    _initializeFirebase();
  }

  // Initialize Firebase
  Future<void> _initializeFirebase() async {
    try {
      _firebaseApp = await Firebase.initializeApp();
      _dbRef = FirebaseDatabase.instanceFor(
        app: _firebaseApp,
        databaseURL:
        "https://iot-app-e1425-default-rtdb.asia-southeast1.firebasedatabase.app/",
      ).ref();

      _loadPumpStatus();
      _loadPumpModes();
    } catch (e) {
      print("Firebase initialization error: $e");
    }
  }

  // Load pump states (manual or auto-controlled)
  void _loadPumpStatus() {
    _pump1Sub = _dbRef.child('Control/Pump1/state').onValue.listen((event) {
      if (!mounted) return;
      bool val = event.snapshot.value as bool? ?? false;
      setState(() {
        pump1 = val; // true = ON
      });
    });

    _pump2Sub = _dbRef.child('Control/Pump2/state').onValue.listen((event) {
      if (!mounted) return;
      bool val = event.snapshot.value as bool? ?? false;
      setState(() {
        pump2 = val;
      });
    });
  }

  // Load pump modes (AUTO/MANUAL)
  void _loadPumpModes() {
    _pump1ModeSub =
        _dbRef.child('Control/Pump1/mode').onValue.listen((event) {
          if (!mounted) return;
          String mode = event.snapshot.value as String? ?? "AUTO";
          setState(() {
            autoMode = (mode.toUpperCase() == "AUTO");
          });
        });

    _pump2ModeSub =
        _dbRef.child('Control/Pump2/mode').onValue.listen((event) {
          if (!mounted) return;
          String mode = event.snapshot.value as String? ?? "AUTO";
          setState(() {
            autoMode = (mode.toUpperCase() == "AUTO");
          });
        });
  }

  // Manual pump control
  void _updatePump1(bool value) {
    _dbRef.child('Control/Pump1/mode').set('MANUAL');
    _dbRef.child('Control/Pump1/state').set(value);
    setState(() {
      pump1 = value;
    });
  }

  void _updatePump2(bool value) {
    _dbRef.child('Control/Pump2/mode').set('MANUAL');
    _dbRef.child('Control/Pump2/state').set(value);
    setState(() {
      pump2 = value;
    });
  }

  // Toggle AUTO mode (manual disabled when AUTO)
  void _toggleAutoMode(bool value) {
    _dbRef.child('Control/Pump1/mode').set(value ? 'AUTO' : 'MANUAL');
    _dbRef.child('Control/Pump2/mode').set(value ? 'AUTO' : 'MANUAL');
    setState(() {
      autoMode = value;
    });
  }

  @override
  void dispose() {
    _pump1Sub?.cancel();
    _pump2Sub?.cancel();
    _pump1ModeSub?.cancel();
    _pump2ModeSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actuator Control'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Auto Mode toggle
            Card(
              color: Colors.lightGreen[100],
              elevation: 3,
              child: ListTile(
                title: const Text('Auto Mode'),
                trailing: Switch(
                  value: autoMode,
                  onChanged: (bool value) => _toggleAutoMode(value),
                ),
              ),
            ),

            // Pump 1 switch
            Card(
              elevation: 3,
              child: ListTile(
                title: const Text('Pump 1'),
                trailing: Switch(
                  value: pump1,
                  onChanged: autoMode
                      ? null
                      : (bool value) {
                    _updatePump1(value);
                  },
                ),
              ),
            ),

            // Pump 2 switch
            Card(
              elevation: 3,
              child: ListTile(
                title: const Text('Pump 2'),
                trailing: Switch(
                  value: pump2,
                  onChanged: autoMode
                      ? null
                      : (bool value) {
                    _updatePump2(value);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
