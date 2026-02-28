import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardPages extends StatefulWidget {
  const DashboardPages({super.key});

  @override
  State<DashboardPages> createState() => _DashboardPagesState();
}

class _DashboardPagesState extends State<DashboardPages> {
  List<Map<String, String>> tasks = [
    {"title": "Fitness", "subtitle": "Exercise and gym"},
    {"title": "Study", "subtitle": "Flutter project"},
    {"title": "Meeting", "subtitle": "Team discussion"},
    {"title": "Shopping", "subtitle": "Buy groceries"},
    {"title": "Reading", "subtitle": "Self improvement"},
    {"title": "Coding", "subtitle": "Practice UI design"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6367FF),
        leading: const Icon(Icons.menu, color: Colors.white),
        centerTitle: true,
        title: Text(
          "28 Feb",
          style: GoogleFonts.josefinSans(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: const [
          Icon(Icons.timer_outlined, color: Colors.white),
          SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          /// HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF6367FF),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                Text(
                  "Today",
                  style: GoogleFonts.roboto(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "${tasks.length} tasks",
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// LIST TASK
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return _taskCard(
                  tasks[index]["title"]!,
                  tasks[index]["subtitle"]!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 🔥 Widget Card Supaya Gak Copy Paste
  Widget _taskCard(String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xFF8494FF),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 4)),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: GoogleFonts.roboto(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(subtitle, style: GoogleFonts.roboto(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
