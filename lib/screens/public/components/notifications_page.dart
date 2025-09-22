import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:intl/intl.dart';

class NotificationItem {
  final String title;
  final String message;
  final DateTime timestamp;
  final bool isRead;

  NotificationItem({
    required this.title,
    required this.message,
    required this.timestamp,
    this.isRead = false,
  });
}

class NotificationsPage extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;

  NotificationsPage({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  final List<NotificationItem> notifications = [
    NotificationItem(
      title: "Vote Confirmation",
      message: "You successfully voted in the 2024 Presidential Election.",
      timestamp: DateTime.now().subtract(Duration(minutes: 5)),
    ),
    NotificationItem(
      title: "New Election Available",
      message: "Speaker of the House Election 2027 is now open.",
      timestamp: DateTime.now().subtract(Duration(hours: 1)),
    ),
    NotificationItem(
      title: "Profile Verified",
      message: "Your NIN and account have been successfully verified.",
      timestamp: DateTime.now().subtract(Duration(days: 1)),
    ),
    NotificationItem(
      title: "System Maintenance",
      message: "Scheduled maintenance from June 15, 2:00AM to 4:00AM.",
      timestamp: DateTime.now().subtract(Duration(days: 3)),
      isRead: true,
    ),
  ];

  String timeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hr ago';
    return DateFormat('MMM dd, yyyy').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final bgColor = isDarkMode ? Colors.black : Colors.white;
    final cardColor = isDarkMode ? Colors.grey[900]! : Colors.grey[100]!;

    return Scaffold(
      backgroundColor: bgColor,
      // appBar: AppBar(
      //   backgroundColor: bgColor,
      //   elevation: 0,
      //   title: Text('Notifications', style: TextStyle(color: textColor)),
      //   iconTheme: IconThemeData(color: textColor),
      // ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: notifications.isEmpty
            ? Center(
                child: Text('No notifications yet.',
                    style: TextStyle(color: textColor.withOpacity(0.6))),
              )
            : ListView.separated(
                itemCount: notifications.length,
                separatorBuilder: (_, __) => SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final note = notifications[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: note.isRead ? cardColor : Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: primaryColor.withOpacity(0.3)),
                    ),
                    child: ListTile(
                      leading: Icon(
                        !note.isRead ? Symbols.notification_important : Symbols.notifications,
                        color: note.isRead ? Colors.grey : primaryColor,
                        size: 25,
                      ),
                      title: Text(note.title,
                          style: TextStyle(
                            fontWeight: note.isRead ? FontWeight.normal : FontWeight.bold,
                            fontSize: 18,
                            color: textColor,
                          )),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(note.message,
                              style: TextStyle(color: textColor.withOpacity(0.75), fontSize: 16)),
                          const SizedBox(height: 3),
                          
                          Text(
                            timeAgo(note.timestamp),
                            style: TextStyle(
                              fontSize: 14,
                              color: textColor.withOpacity(0.5),
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                      trailing: Icon(
                        Symbols.chevron_right,
                        color: Colors.grey,
                      ),
                      onTap: () {
                        // Optional: mark as read or navigate to detail
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
