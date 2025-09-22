import 'package:flutter/material.dart';

class ElectionResult {
  final String title;
  final DateTime endDate;
  bool isPublished;

  ElectionResult({
    required this.title,
    required this.endDate,
    this.isPublished = false,
  });
}

class PublishResultsPage extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;

  const PublishResultsPage({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  @override
  State<PublishResultsPage> createState() => _PublishResultsPageState();
}

class _PublishResultsPageState extends State<PublishResultsPage> {
  final List<ElectionResult> completedElections = [
    ElectionResult(
      title: 'Student Council Election 2025',
      endDate: DateTime.now().subtract(const Duration(days: 2)),
      isPublished: false,
    ),
    ElectionResult(
      title: 'Board Member Poll 2024',
      endDate: DateTime.now().subtract(const Duration(days: 5)),
      isPublished: true,
    ),
  ];

  void togglePublish(int index) {
    setState(() {
      completedElections[index].isPublished = !completedElections[index].isPublished;
    });
  }

  final Map<int, String> weekMap = {
    1: "Sunday",
    2: "Monday",
    3: "Tuesday",
    4: "Wendesday",
    5: "Thursday",
    6: "Friday",
    7: "Saturday",
  };

  String modifiedDate(DateTime time) {
    var weekDay = weekMap[time.weekday];

    var day = (time.day).toString().padLeft(2, "0");
    var month = (time.month).toString().padLeft(2, "0");
    var year = time.year;

    var hour = (time.hour % 12).toString().padLeft(2, "0");
    var minute = time.minute;
    var meridian = time.hour < 12 ? "AM" : "PM";

    // Wednesday, 04/06/2025 (07:25 PM) ~ DD.MM.YYYY
    return "$weekDay, $day/$month/$year ($hour:$minute $meridian)";
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkMode ? Colors.black : Colors.white;
    final cardColor = widget.isDarkMode ? Colors.grey[900]! : Colors.grey[100]!;
    final textColor = widget.isDarkMode ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: bgColor,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: completedElections.length,
        itemBuilder: (context, index) {
          final election = completedElections[index];

          return Card(
            color: cardColor,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          election.title,
                          style: TextStyle(
                            color: textColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Ended: ${modifiedDate(election.endDate)}',
                          style: TextStyle(color: textColor.withOpacity(0.7), fontSize: 16),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          election.isPublished ? 'Results published' : 'Results not published',
                          style: TextStyle(
                            color: election.isPublished ? Colors.green : Colors.red,
                            fontWeight: FontWeight.w600,
                            fontSize: 16
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: election.isPublished ? Colors.redAccent : Colors.grey[300],
                    ),
                    onPressed: () => togglePublish(index),
                    child: Text(election.isPublished ? 'Unpublish' : 'Publish', style: TextStyle(
                      fontSize: 16, color: election.isPublished ? Colors.white : Colors.deepOrange
                    )),
                  ),

                  if (election.isPublished) ...[
                    const SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                    ),
                    onPressed: () {},
                    child: Text('View', style: TextStyle(
                      fontSize: 16, color: Colors.deepOrange
                    )),
                  ),
                  ]
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
