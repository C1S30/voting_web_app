import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Election {
  final String title;
  final DateTime startDate;
  final DateTime endDate;
  final String status;

  Election({
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.status,
  });

  double progressPercent() {
    final now = DateTime.now();
    if (now.isBefore(startDate)) return 0.0;
    if (now.isAfter(endDate)) return 1.0;
    final totalDuration = endDate.difference(startDate).inSeconds;
    final elapsed = now.difference(startDate).inSeconds;
    return elapsed / totalDuration;
  }
}

class MonitorElectionsPage extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;

  MonitorElectionsPage({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  String commaSeparator(String value) {
    return NumberFormat('#,###').format(int.tryParse(value) ?? 0);
  }

  final List<Election> dummyElections = [
    Election(
      title: 'Lagos State Governorship Election, 2026',
      startDate: DateTime.now().subtract(const Duration(days: 5)),
      endDate: DateTime.now().add(const Duration(days: 10)),
      status: 'Ongoing',
    ),
    Election(
      title: 'Speaker, House of Representatives, 2026',
      startDate: DateTime.now().add(const Duration(days: 3)),
      endDate: DateTime.now().add(const Duration(days: 7)),
      status: 'Upcoming',
    ),
    Election(
      title: 'Nigerian National Presidential Election, 2027',
      startDate: DateTime.now().subtract(const Duration(days: 10)),
      endDate: DateTime.now().subtract(const Duration(days: 1)),
      status: 'Completed',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? Colors.black : Colors.white;
    final cardColor = isDarkMode ? Colors.grey[900]! : Colors.grey[200]!;
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final dateFormat = DateFormat('EEE, MMM d, yyyy • h:mm a');

    return Scaffold(
      backgroundColor: bgColor,
      // appBar: AppBar(
      //   backgroundColor: primaryColor.withOpacity(0.1),
      //   elevation: 0,
      //   title: const Text('Monitor Elections'),
      // ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyElections.length,
        itemBuilder: (context, index) {
          final election = dummyElections[index];
          final progress = election.progressPercent();
          final voteCount = commaSeparator(
              (Random().nextInt(60000) + 1000).toString());

          Color statusColor = Colors.grey;
          switch (election.status) {
            case "Ongoing":
              statusColor = Colors.orange;
              break;
            case "Upcoming":
              statusColor = Colors.redAccent;
              break;
            case "Completed":
              statusColor = Colors.green;
              break;
          }

          return Card(
            color: cardColor,
            margin: const EdgeInsets.only(bottom: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    election.title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 24,
                    runSpacing: 16,
                    children: [
                      _infoItem("Start", dateFormat.format(election.startDate), Icons.play_arrow),
                      _infoItem(
                          election.status == "Completed" ? "Ended" : "End",
                          dateFormat.format(election.endDate),
                          Icons.stop),
                      _infoItem("Status", election.status,
                          Icons.info, color: statusColor),
                      if (election.status != "Upcoming")
                        _infoItem("Votes", voteCount, Icons.how_to_vote),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (election.status == "Ongoing")
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Progress", style: TextStyle(fontSize: 16)),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 10,
                            backgroundColor: Colors.grey[400],
                            color: accentColor,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "${(progress * 100).toStringAsFixed(1)}% completed",
                          style: TextStyle(color: textColor),
                        ),
                      ],
                    ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: ElevatedButton.icon(
                      onPressed: election.status == "Completed" ? () {} : null,
                      icon: const Icon(Icons.publish),
                      label: const Text("Publish Result"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: election.status == "Completed"
                            ? accentColor
                            : Colors.grey,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 24,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _infoItem(String label, String value, IconData icon,
      {Color? color}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: color ?? Colors.grey),
        const SizedBox(width: 6),
        Text(
          "$label: ",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            color: color ?? Colors.grey[700],
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
