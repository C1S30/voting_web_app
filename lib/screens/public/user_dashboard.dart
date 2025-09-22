import 'package:flutter/material.dart';
import 'package:janus/screens/admin/components/nav_item.dart';
import 'package:janus/core/utils/top_bar.dart';
import 'package:janus/core/utils/sidebar.dart';
import 'package:janus/screens/public/components/notifications_page.dart';
import 'package:janus/screens/public/components/result_page.dart';
import 'package:janus/screens/public/components/vote_page.dart';
import 'package:janus/screens/public/components/my_votes_page.dart';
import 'package:janus/screens/public/components/settings_page.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';
import 'package:janus/providers/main_provider.dart';

class UserDashboard extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback toggleTheme;
  final Color primaryColor;
  final Color secondaryColor;
  final Color accentColor;

  const UserDashboard({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
  });

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> with SingleTickerProviderStateMixin {
  bool isSidebarExpanded = false;
  final ScrollController scrollController = ScrollController();

  final List<NavItem> navItems = const [
    NavItem(title: 'Vote', icon: Icons.how_to_vote),
    NavItem(title: 'My Votes', icon: Symbols.select_check_box),
    NavItem(title: 'Election Results', icon: Symbols.leaderboard),
    NavItem(title: 'Notifications', icon: Symbols.notifications_active),
    NavItem(title: 'Profile Settings', icon: Symbols.settings),
  ];

  late final AnimationController _animationController;
  late final Animation<double> _widthAnimation;

  final String userName = "Marcus Holloway";
  final String email = "holl0wMarc@mail.com";

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _widthAnimation = Tween<double>(begin: 72, end: 220).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    if (isSidebarExpanded) _animationController.forward();
  }

  void toggleSidebar() {
    setState(() {
      isSidebarExpanded = !isSidebarExpanded;
      isSidebarExpanded
          ? _animationController.forward()
          : _animationController.reverse();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = widget.primaryColor;
    final secondaryColor = widget.secondaryColor;
    final accentColor = widget.accentColor;
    final isDarkMode = widget.isDarkMode;

    return Consumer<MainProvider>(
      builder: (context, state, _) {
        final currentNavItem = navItems[state.selectedIndex];

        return Scaffold(
          body: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 72),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Bar
                    TopBar(
                      secondaryColor: secondaryColor, 
                      primaryColor: primaryColor, 
                      accentColor: accentColor, 
                      isDarkMode: isDarkMode, 
                      toggleTheme: widget.toggleTheme, 
                      userName: userName.split(" ")[0], 
                      currentPageTitle: currentNavItem.title, 
                      currentIcon: currentNavItem.icon,
                      isSidebarExpanded: isSidebarExpanded,
                    ),

                    // Dashboard Body
                    Flexible(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isDarkMode
                                ? [Colors.grey[900]!, Colors.grey[800]!]
                                : [Colors.grey[100]!, Colors.grey[50]!],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child:
                            _getPageByIndex(state.selectedIndex, primaryColor, accentColor, secondaryColor, isDarkMode),
                      ),
                    ),
                  ],
                ),
              ),

              // Sidebar
              Sidebar(
                selectedIndex: state.selectedIndex,
                onItemTap: (index) {
                  if (isSidebarExpanded) {
                    toggleSidebar();
                  }
                  state.selectedIndex = index;
                },
                isSidebarExpanded: isSidebarExpanded,
                primaryColor: primaryColor,
                secondaryColor: secondaryColor,
                widthAnimation: _widthAnimation,
                navItems: navItems,
                accentColor: accentColor,
                isDarkMode: isDarkMode,
                toggleSidebar: toggleSidebar,
                userName: userName,
                email: email,
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _getPageByIndex(int index, Color primaryColor, Color accentColor, Color secondaryColor, bool isDarkMode) {
  switch (index) {
    case 0: // Create Elections/Polls
      return VotePage(
        primaryColor: primaryColor,
        accentColor: accentColor,
        isDarkMode: isDarkMode,
      );
    
    case 1:
      return MyVotesPage(isDarkMode: isDarkMode, primaryColor: primaryColor, accentColor: accentColor);
    
    case 2:
      return ResultsPage(primaryColor: primaryColor, accentColor: accentColor, isDarkMode: isDarkMode);
    
    case 3:
      return NotificationsPage(isDarkMode: isDarkMode, primaryColor: primaryColor, accentColor: accentColor);
    
    case 4:
      return SettingsPage(isDarkMode: isDarkMode, primaryColor: primaryColor, accentColor: accentColor);
      
    default:
      return Center(child: Text('Page under construction', style: TextStyle(fontSize: 23)));
  }
}
