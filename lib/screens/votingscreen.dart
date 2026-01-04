import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VotingScreen extends StatefulWidget {
  const VotingScreen({super.key});

  @override
  State<VotingScreen> createState() => _VotingScreenState();
}

class _VotingScreenState extends State<VotingScreen> {
  String selectedCandidate = "";
  final _voterIdController = TextEditingController();

  List<String> candidates = [
    "BJP",
    "INC",
    "AAP",
  ];

  @override
  void dispose() {
    _voterIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFF0D47A1),
        title: Text("Vote Now",
        style:TextStyle(
          color: Colors.white),
          ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "Select Your Party",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: candidates.map((candidate) {
                  return Card(
                    child: ListTile(
                      title: Text(candidate),
                      leading: Radio<String>(
                        activeColor: Color(0xFF42A5F5),
                        value: candidate,
                        groupValue: selectedCandidate,
                        onChanged: (value) {
                          setState(() {
                            selectedCandidate = value!;
                          });
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 10),            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _voterIdController,
                decoration: const InputDecoration(
                  labelText: 'Enter Voter ID',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
            ),
            const SizedBox(height: 10),            ElevatedButton(
              onPressed: selectedCandidate.isEmpty || _voterIdController.text.isEmpty
                  ? null
                  : () async {
                      final user = FirebaseAuth.instance.currentUser;
                      if (user != null) {
                        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
                          'voterId': _voterIdController.text,
                          'hasVoted': true,
                          'votedFor': selectedCandidate,
                        }, SetOptions(merge: true));
                      }
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Vote Submitted"),
                          content: Text(
                              "You voted for $selectedCandidate"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text("OK"),
                            )
                          ],
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF42A5F5),
                padding:
                    EdgeInsets.symmetric(horizontal: 40, vertical: 14),
              ),
              child: Text(
                "Submit Vote",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
