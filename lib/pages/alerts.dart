import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../layout/app_drawer.dart';
import '../layout/app_header.dart';
import '../widgets/animated_background.dart';

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  List<Map<String, dynamic>> _alerts = [
    {
      'title': 'Alert 1',
      'time': 'Today at 2:30 PM',
      'status': 'Emergency detected',
      'color': Colors.red,
    },
    {
      'title': 'Alert 2',
      'time': 'Yesterday at 5:15 PM',
      'status': 'False alarm cancelled',
      'color': Colors.orange,
    },
    {
      'title': 'Alert 3',
      'time': '2 days ago at 3:45 PM',
      'status': 'Emergency confirmed',
      'color': Colors.red,
    },
  ];

  void _deleteAlert(int index) {
    setState(() {
      _alerts.removeAt(index);
    });
  }

  void _deleteAllAlerts() {
    setState(() {
      _alerts = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return Scaffold(
          drawer: AppDrawer(),
          appBar: AppHeader(title: "Recent Alerts"),
          body: AnimatedBackground(
            isDark: themeProvider.isDark,
            child: SafeArea(
              child: Column(
                children: [
                  // Delete All button
                  Container(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red.shade300, size: 28),
                      tooltip: 'Delete All Alerts',
                      onPressed: _alerts.isNotEmpty ? _deleteAllAlerts : null,
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      itemCount: _alerts.length,
                      itemBuilder: (context, idx) {
                        final alert = _alerts[idx];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: themeProvider.isDark
                                ? Colors.grey.shade900
                                : Colors.white,
                            border: Border.all(color: alert['color']!.withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: alert['color'].withOpacity(0.2),
                                child: Icon(Icons.warning, color: alert['color']),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      alert['title'],
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: themeProvider.isDark ? Colors.white : Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      alert['time'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: themeProvider.isDark
                                            ? Colors.grey.shade400
                                            : Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    alert['status'],
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: alert['color'],
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  IconButton(
                                    icon: Icon(Icons.delete, color: Colors.red.shade400),
                                    tooltip: 'Delete Alert',
                                    onPressed: () => _deleteAlert(idx),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
