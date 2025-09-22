import 'package:flutter/material.dart';
import 'package:janus/core/utils/logo.dart';
import 'package:janus/screens/admin/components/nav_item.dart';
import 'package:janus/providers/auth_provider.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class Sidebar extends StatelessWidget {
  final bool isSidebarExpanded;
  final Animation<double> widthAnimation;
  final List<NavItem> navItems;
  final int selectedIndex;
  final ValueChanged<int> onItemTap;
  final VoidCallback toggleSidebar;
  final Color primaryColor;
  final Color secondaryColor;
  final Color accentColor;
  final bool isDarkMode;
  final String userName;
  final String email;
  final IconData? profilePic;

  const Sidebar({
    super.key,
    required this.isSidebarExpanded,
    required this.widthAnimation,
    required this.navItems,
    required this.selectedIndex,
    required this.onItemTap,
    required this.toggleSidebar,
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
    required this.isDarkMode,
    required this.userName,
    required this.email,
    this.profilePic
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, object, _) {
        return AnimatedBuilder(
          animation: widthAnimation,
          builder: (context, child) {
            return AnimatedContainer(
              duration: Duration(milliseconds: 200),
              // margin: EdgeInsets.only(left: 5, top: 5, bottom: 5),
              width: widthAnimation.value,
              decoration: BoxDecoration(
                color: Color(0xff1b2627),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 25),
                  GestureDetector(
                    onTap: toggleSidebar,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) => ScaleTransition(
                        scale: animation,
                        child: child,
                      ),
                      child: !isSidebarExpanded ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // const Spacer(),
                          Icon(
                            Symbols.fingerprint,
                            size: 28,
                            color: Color(0xffb2f35f),
                            key: ValueKey(isSidebarExpanded),
                          ),
                          // const Spacer(),
                        ],
                      ) : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Logo(),
                          Icon(Symbols.arrow_menu_close, color: Colors.white)
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
            
                  Expanded(
                    child: ListView.builder(
                      itemCount: navItems.length,
                      itemBuilder: (context, index) {
                        final item = navItems[index];
                        final isSelected = selectedIndex == index;
                    
                        return InkWell(
                          onTap: () => onItemTap(index),
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 150),
                            decoration: BoxDecoration(
                              color: isSelected
                                ? Color(0xff2c3d3f)
                                : Colors.transparent,
                              borderRadius: BorderRadius.circular(5)
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: isSidebarExpanded ? 14 : 12,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  item.icon, weight: 300, size: 25,
                                  color: isSelected ? Color(0xffb2f35f) : accentColor,
                                ),
                                if (isSidebarExpanded)
                                  const SizedBox(width: 12),
                                if (isSidebarExpanded)
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                    
                  InkWell(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: isSidebarExpanded ? 14 : 12,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
            
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Color(0xff2c3d3f),
                            shape: BoxShape.circle
                          ),
                          child: Center(
                            child: Icon(profilePic ?? Icons.person, size: 23, color: Color(0xffb2f35f)),
                          ),
                        ),
            
                        if (isSidebarExpanded) const SizedBox(width: 8),
                        if (isSidebarExpanded)
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  userName,
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: primaryColor,
                                    height: 1
                                  ),
                                ),
                                Text(
                                  email,
                                  style: TextStyle(
                                    fontSize: 15,
                                    overflow: TextOverflow.ellipsis,
                                    color: primaryColor,
                                    height: 1
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                //   InkWell(
                //   onTap: () => object.logout(),
                //   child: Container(
                //     padding: EdgeInsets.symmetric(
                //       horizontal: 12,
                //       vertical: isSidebarExpanded ? 14 : 12,
                //     ),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         Icon(
                //           Icons.logout,
                //           color: Colors.deepOrange,
                //         ),
                //         if (isSidebarExpanded) const SizedBox(width: 12),
                //         if (isSidebarExpanded)
                //           Expanded(
                //             child: Text(
                //               "Logout",
                //               style: TextStyle(
                //                 fontSize: 16,
                //                 color: selectedIndex == 7
                //                     ? Colors.deepOrange
                //                     : primaryColor,
                //               ),
                //             ),
                //           ),
                //       ],
                //     ),
                //   ),
                // )
                ],
              ),
            );
          },
        );
      }
    );
  }
}
