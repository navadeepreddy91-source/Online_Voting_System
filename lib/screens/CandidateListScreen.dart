import 'package:flutter/material.dart';

class CandidateListScreen extends StatelessWidget {
  const CandidateListScreen({super.key});

  final List<Map<String, String>> candidates = const [
    {
      "party": "BJP",
      "status": "Leading",
      "state": "Uttar Pradesh",
      "constituency": "Varanasi",
    },
    {
      "party": "INC",
      "status": "Trailing",
      "state": "Maharashtra",
      "constituency": "Mumbai South",
    },
    {
      "party": "AAP",
      "status": "Won",
      "state": "Delhi",
      "constituency": "New Delhi",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D47A1),
        title: const Text("Election Candidates"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: candidates.length,
        itemBuilder: (context, index) {
          final candidate = candidates[index];

          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  infoRow("Party", candidate["party"]!),
                  infoRow("Status", candidate["status"]!),
                  infoRow("State", candidate["state"]!),
                  infoRow("Constituency", candidate["constituency"]!),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(
            "$title: ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
