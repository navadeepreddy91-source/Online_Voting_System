import 'dart:async';

import 'package:flutter/material.dart';

class ElectionResultScreen extends StatefulWidget {
  const ElectionResultScreen({super.key});

  @override
  State<ElectionResultScreen> createState() => _ElectionResultScreenState();
}

class _ElectionResultScreenState extends State<ElectionResultScreen> {
  Map<String, int> voteCounts = {
    'BJP': 0,
    'INC': 0,
    'AAP': 0,
  };
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startIncrementingVotes();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startIncrementingVotes() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        final parties = voteCounts.keys.toList();
        final randomParty = parties[DateTime.now().millisecondsSinceEpoch % parties.length];
        voteCounts[randomParty] = (voteCounts[randomParty] ?? 0) + 1;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D47A1),
        title: const Text("Results",
        style: TextStyle(
          color: Colors.white),
          ),
        centerTitle: true,
      ),
      body: ListView(
        children: voteCounts.entries.map((entry) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(
                entry.key,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: Text(
                "Votes: ${entry.value}",
                style: const TextStyle(fontSize: 16),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
