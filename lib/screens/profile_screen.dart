import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String voterId = 'N/A';
  bool hasVoted = false;
  String phone = 'N/A';
  String address = 'N/A';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (doc.exists) {
        final data = doc.data();
        setState(() {
          voterId = data?['voterId'] ?? 'N/A';
          hasVoted = data?['hasVoted'] ?? false;
          phone = data?['phone'] ?? 'N/A';
          address = data?['address'] ?? 'N/A';
        });
      }
    }
  }

  static const Color darkBlue = Color(0xFF0D47A1);
  static const Color lightBlue = Color(0xFF90CAF9);
  static const Color black = Colors.black;
  static const Color white = Colors.white;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: white,

      appBar: AppBar(
        backgroundColor: darkBlue,
        title: const Text("Profile"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            CircleAvatar(
              radius: 45,
              backgroundColor: lightBlue,
              child: Icon(Icons.person, size: 45, color: darkBlue),
            ),

            SizedBox(height: 12),

            Text(
              user?.displayName ?? 'User',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: black,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              user?.email ?? '',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 24),

            _infoTile("Voter ID", voterId),
            _infoTile("Phone", phone),
            _infoTile("Address", address),
            _infoTile(
              "Voting Status",
              hasVoted ? "Voted" : "Not Voted",
            ),

            Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: darkBlue,
                padding: EdgeInsets.symmetric(
                  horizontal: 60,
                  vertical: 14,
                ),
              ),
              onPressed: () async {
                await AuthService().logout();
                if (mounted) {
                  Navigator.popUntil(context, (route) => route.isFirst);
                }
              },
              child: Text(
                "Logout",
                style: TextStyle(color: white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: lightBlue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: darkBlue,
            ),
          ),
        ],
      ),
    );
  }
}
