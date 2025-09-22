import 'package:flutter/material.dart';
import 'package:janus/screens/admin/components/announcements.dart';
import 'package:janus/screens/admin/components/approved_voters.dart';
import 'package:janus/screens/admin/components/create_elections.dart';
import 'package:janus/screens/admin/components/manage_candidates.dart';
import 'package:janus/screens/admin/components/monitor_elections.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:provider/provider.dart';
import 'package:janus/providers/main_provider.dart';
import 'package:janus/core/utils/sidebar.dart';
import 'package:janus/core/utils/top_bar.dart';
import 'package:janus/screens/admin/components/nav_item.dart';

class AdminDashboard extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback toggleTheme;
  final Color primaryColor;
  final Color secondaryColor;
  final Color accentColor;

  const AdminDashboard({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
  });

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard>
    with SingleTickerProviderStateMixin {
  bool isSidebarExpanded = false;
  final ScrollController scrollController = ScrollController();
  late final AnimationController _animationController;
  late final Animation<double> _widthAnimation;

  final List<NavItem> navItems = const [
    NavItem(title: 'Create Election', icon: Icons.how_to_vote),
    NavItem(title: 'Manage Candidates', icon: Symbols.manage_accounts),
    NavItem(title: 'Approved Voters', icon: Symbols.verified),
    NavItem(title: 'Monitor Elections', icon: Symbols.query_stats),
    // NavItem(title: 'Publish Results', icon: Symbols.social_leaderboard),
    // NavItem(title: 'Audit Logs', icon: Symbols.receipt_long),
    NavItem(title: 'Announcements', icon: Symbols.campaign),
  ];

  final String userName = "James Potter";
  final String email = "jamesPtr19@mail.com";

  void toggleSidebar() {
    setState(() {
      isSidebarExpanded = !isSidebarExpanded;
      if (isSidebarExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _widthAnimation =
        Tween<double>(begin: 70, end: 220).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    if (isSidebarExpanded) {
      _animationController.forward();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.primaryColor;
    final s = widget.secondaryColor;
    final a = widget.accentColor;
    final isDark = widget.isDarkMode;

    return Consumer<MainProvider>(
      builder: (context, object, _) {
        final currentNavItem = navItems[object.selectedIndex];
        return Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 70),
                child: Column(
                  children: [
                    TopBar(
                      secondaryColor: s,
                      primaryColor: p,
                      accentColor: a,
                      isDarkMode: isDark,
                      toggleTheme: widget.toggleTheme,
                      userName: userName.split(" ")[0],
                      currentPageTitle: currentNavItem.title,
                      currentIcon: currentNavItem.icon,
                      isSidebarExpanded: isSidebarExpanded,
                    ),
                    Flexible(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xff1b2627),
                          gradient: LinearGradient(
                            colors: isDark
                                ? [Colors.grey[900]!, Colors.grey[800]!]
                                : [Colors.grey[100]!, Colors.grey[50]!],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child:
                            _getPageByIndex(object.selectedIndex, p, a, isDark),
                      ),
                    ),
                  ],
                ),
              ),
              Sidebar(
                isSidebarExpanded: isSidebarExpanded,
                widthAnimation: _widthAnimation,
                navItems: navItems,
                selectedIndex: object.selectedIndex,
                onItemTap: (index) => object.selectedIndex = index,
                toggleSidebar: toggleSidebar,
                primaryColor: p,
                secondaryColor: s,
                accentColor: a,
                isDarkMode: isDark,
                userName: userName,
                email: email,
                profilePic: Symbols.person,
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _getPageByIndex(
    int index, Color primaryColor, Color accentColor, bool isDarkMode) {
  switch (index) {
    case 0: // Create Elections/Polls
      return CreateElections(
        primaryColor: primaryColor,
        accentColor: accentColor,
        isDarkMode: isDarkMode,
      );

    case 1:
      return ManageCandidatesPage(
          primaryColor: primaryColor,
          accentColor: accentColor,
          isDarkMode: isDarkMode);

    case 2:
      return ApprovedVotersPage(
          primaryColor: primaryColor,
          accentColor: accentColor,
          isDarkMode: isDarkMode);

    case 3:
      return MonitorElectionsPage(
          primaryColor: primaryColor,
          accentColor: accentColor,
          isDarkMode: isDarkMode);

    // case 4:
    //   return AuditLogsPage(
    //     primaryColor: primaryColor,
    //     accentColor: accentColor,
    //     isDarkMode: isDarkMode
    //   );

    case 4:
      return AnnouncementsPage(
          primaryColor: primaryColor,
          accentColor: accentColor,
          isDarkMode: isDarkMode);

    default:
      return Center(child: Text('Page under construction'));
  }
}
