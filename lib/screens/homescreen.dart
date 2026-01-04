import 'package:flutter/material.dart';
import '../widgets/watermark_scaffold.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color darkBlue = Color(0xFF0D47A1);
  static const Color lightBlue = Color(0xFF90CAF9);
  static const Color white = Colors.white;
  static const Color black = Colors.black;

  @override
  Widget build(BuildContext context) {
    return WatermarkScaffold(
      child: Scaffold(
        backgroundColor: white,
        drawer: _buildDrawer(context),

        appBar: AppBar(
          elevation: 0,
          backgroundColor: darkBlue,
          iconTheme: IconThemeData(color: white),
          title: Text(
            "SecureBallot",
            style: TextStyle(
              color: white,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
        ),

        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 20),

              Text(
                "Welcome back",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              SizedBox(height: 4),

              Text(
                "Voter Dashboard",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: black,
                ),
              ),

              SizedBox(height: 24),

              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _softTile(
                            context,
                            title: "Candidates",
                            subtitle: "View profiles",
                            icon: Icons.people,
                            route: '/candidates',
                          ),
                          SizedBox(width: 14),
                          _softTile(
                            context,
                            title: "Vote",
                            subtitle: "Cast securely",
                            icon: Icons.how_to_vote,
                            route: '/voting',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 14),
                    Expanded(
                      child: Row(
                        children: [
                          _softTile(
                            context,
                            title: "Results",
                            subtitle: "Live data",
                            icon: Icons.bar_chart,
                            route: '/results',
                          ),
                          SizedBox(width: 14),
                          _softTile(
                            context,
                            title: "Profile",
                            subtitle: "Your details",
                            icon: Icons.person,
                            route: '/profile',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _softTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required String route,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.pushNamed(context, route),
        child: Container(
          padding: EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(115, 144, 202, 249), // ~45%
                Color.fromARGB(38, 144, 202, 249),  // ~15%
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 28, color: darkBlue),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: black,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: darkBlue),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                "SecureBallot",
                style: TextStyle(
                  color: white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          _drawerItem(context, Icons.home, "Home", '/home'),
          _drawerItem(context, Icons.people, "Candidates", '/candidates'),
          _drawerItem(context, Icons.how_to_vote, "Vote", '/voting'),
          _drawerItem(context, Icons.bar_chart, "Results", '/results'),
          _drawerItem(context, Icons.person, "Profile", '/profile'),
        ],
      ),
    );
  }

  ListTile _drawerItem(
    BuildContext context,
    IconData icon,
    String text,
    String route,
  ) {
    return ListTile(
      leading: Icon(icon, color: darkBlue),
      title: Text(text),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
    );
  }
}
