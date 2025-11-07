import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/user_provider.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  const AppHeader({this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<UserProvider, ThemeProvider>(
      builder: (context, userProvider, themeProvider, _) {
        final userName =
            (userProvider.userName != null && userProvider.userName!.isNotEmpty)
                ? userProvider.userName!
                : 'U';

        return AppBar(
          // Hamburger icon (Drawer trigger)
          leading: IconButton(
            icon: Icon(Icons.menu, color: Colors.pink.shade400),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            tooltip: 'Menu',
          ),
          title: Text(
            title ?? 'SafeHer',
            style: TextStyle(
              color: Colors.pink.shade700,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.pink.shade50,
          foregroundColor: Colors.pink.shade700,
          elevation: 0,
          actions: [
            // Home button at top right
            IconButton(
              icon: Icon(Icons.home, color: Colors.pink.shade400),
              tooltip: "Go to Home",
              onPressed: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  '/main_layout',
                  (route) => false,
                );
              },
            ),
            // Theme toggle
            IconButton(
              icon: Icon(
                themeProvider.isDark ? Icons.light_mode : Icons.dark_mode,
                color: Colors.pink.shade600,
              ),
              onPressed: () => themeProvider.toggleTheme(),
              tooltip: 'Toggle Theme',
            ),
            // Profile/Settings Popup
            PopupMenuButton<int>(
              icon: CircleAvatar(
                backgroundColor: Colors.pink.shade400,
                radius: 16,
                child: Text(
                  userName[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              onSelected: (item) {
                if (item == 1) {
                  Navigator.pushNamed(context, '/profile');
                } else if (item == 2) {
                  Navigator.pushNamed(context, '/privacy');
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem<int>(
                  value: 1,
                  child: Row(
                    children: [
                      Icon(Icons.person, color: Colors.pink.shade600, size: 20),
                      SizedBox(width: 8),
                      Text('Profile'),
                    ],
                  ),
                ),
                PopupMenuDivider(),
                PopupMenuItem<int>(
                  value: 2,
                  child: Row(
                    children: [
                      Icon(Icons.settings, color: Colors.pink.shade600, size: 20),
                      SizedBox(width: 8),
                      Text('Settings'),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(width: 8),
          ],
        );
      },
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
