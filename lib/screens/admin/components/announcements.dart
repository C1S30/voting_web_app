import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AnnouncementsPage extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;

  const AnnouncementsPage({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  @override
  State<AnnouncementsPage> createState() => _AnnouncementsPageState();
}

class _AnnouncementsPageState extends State<AnnouncementsPage> {
  List<Map<String, String>> announcements = [
    {
      'title': 'Election Date Confirmed',
      'date': '2025-05-25',
      'description': 'The upcoming election is scheduled for June 10th, 2025.',
    },
    {
      'title': 'System Maintenance',
      'date': '2025-05-22',
      'description': 'Scheduled maintenance on May 30th from 12 AM to 4 AM UTC.',
    },
    {
      'title': 'New Feature Release',
      'date': '2025-05-20',
      'description': 'Introducing multi-factor authentication for better security.',
    },
  ];

  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  void _showAddAnnouncementDialog() {
    _titleController.clear();
    _descController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: widget.isDarkMode ? Colors.grey[900] : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Add Announcement'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.redAccent)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.accentColor,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            ),
            onPressed: () {
              final title = _titleController.text.trim();
              final desc = _descController.text.trim();
              if (title.isNotEmpty && desc.isNotEmpty) {
                setState(() {
                  announcements.insert(0, {
                    'title': title,
                    'date': DateFormat('yyyy-MM-dd').format(DateTime.now()),
                    'description': desc,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkMode ? Colors.black : Colors.white;
    final textColor = widget.isDarkMode ? Colors.white : Colors.black87;
    final cardColor = widget.isDarkMode ? Colors.grey[900]! : Colors.grey[100]!;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('System Announcements'),
        backgroundColor: widget.primaryColor.withOpacity(0.1),
        elevation: 1,
        centerTitle: true,
      ),
      body: announcements.isEmpty
          ? Center(
              child: Text(
                'No announcements yet.',
                style: TextStyle(color: textColor, fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: (announcements.length / 2).ceil(),
              itemBuilder: (context, rowIndex) {
                final startIndex = rowIndex * 2;
                final ann1 = announcements[startIndex];
                final ann2 = (startIndex + 1 < announcements.length)
                    ? announcements[startIndex + 1]
                    : null;

                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildAnnouncementCard(ann1, cardColor, textColor)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ann2 != null
                              ? _buildAnnouncementCard(ann2, cardColor, textColor)
                              : const SizedBox(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                  ],
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: widget.accentColor,
        foregroundColor: Colors.black,
        icon: const Icon(Icons.add),
        label: const Text("New"),
        onPressed: _showAddAnnouncementDialog,
      ),
    );
  }
}

Widget _buildAnnouncementCard(Map<String, String> ann, Color cardColor, Color textColor) {
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: cardColor,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
      border: Border(
        left: BorderSide(color: const Color(0xffb2f35f), width: 4),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ann['title']!,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          ann['description']!,
          style: TextStyle(fontSize: 15.5, color: textColor.withOpacity(0.9)),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
            const SizedBox(width: 6),
            Text(
              DateFormat('EEE, dd MMM yyyy').format(DateTime.parse(ann['date']!)),
              style: TextStyle(
                fontSize: 14,
                color: textColor.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
