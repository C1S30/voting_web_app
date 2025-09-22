import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class TopBar extends StatelessWidget {
  final Color secondaryColor;
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;
  final VoidCallback toggleTheme;
  final String userName;
  final String currentPageTitle;
  final IconData currentIcon;
  final bool isSidebarExpanded;

  const TopBar(
      {super.key,
      required this.secondaryColor,
      required this.primaryColor,
      required this.accentColor,
      required this.isDarkMode,
      required this.toggleTheme,
      required this.userName,
      required this.currentPageTitle,
      required this.currentIcon,
      required this.isSidebarExpanded});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Color(0xff1b2627),
        border: Border(bottom: BorderSide(color: Colors.white12)),
      ),
      child: Row(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Home",
                  style: const TextStyle(fontSize: 25, color: Colors.white)),
              const SizedBox(width: 5),
              Icon(Symbols.chevron_right, size: 20, color: Colors.white),
              const SizedBox(width: 5),
              Text(currentPageTitle,
                  style: const TextStyle(fontSize: 23, color: Colors.white)),
              const SizedBox(width: 5),
              Icon(currentIcon, size: 23, color: Colors.white),
            ],
          ),

          // Row(
          //   children: [
          //     if (MediaQuery.sizeOf(context).width > 550)
          //       Text('Good morning, $userName',
          //           style: TextStyle(color: primaryColor, fontSize: 22)),
          //     const SizedBox(width: 5),
          //     if (MediaQuery.sizeOf(context).width > 400)
          //       IconButton(
          //         icon: Icon(
          //           isDarkMode ? Icons.light_mode : Icons.dark_mode,
          //           color: primaryColor,
          //         ),
          //         onPressed: toggleTheme,
          //         tooltip:
          //             isDarkMode ? "Switch to Light Mode" : "Switch to Dark Mode",
          //       ),
          //   ],
          // ),
        ],
      ),
    );
  }
}
