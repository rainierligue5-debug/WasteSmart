import 'package:flutter/material.dart';
import 'HomePageContent.dart';
import 'request.dart';
import 'schedule.dart';
import 'settings.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  // Store user requests
  final List<Map<String, String>> _userRequests = [];

  final List<String> _titles = [
    'Home',
    'Request Collection',
    'Schedule',
    'Settings',
  ];

  // Add request from RequestPage
  void _addRequest(Map<String, String> requestData) {
    setState(() {
      _userRequests.insert(0, requestData); // Add new request on top
      _currentIndex = 0; // Navigate back to Home tab
    });
  }

  void _navigateToSignIn() {
    Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePageContent(
        navigateToRequests: () => setState(() => _currentIndex = 1),
        userRequests: _userRequests,
      ),
      RequestPage(onRequestSubmitted: _addRequest),
      SchedulePage(userRequests: _userRequests),
      SettingsPage(),
    ];

    return Scaffold(
      appBar: _currentIndex == 0
          ? null
          : AppBar(
              title: Text(_titles[_currentIndex]),
              actions: [
                if (_currentIndex == 3)
                  IconButton(
                    icon: const Icon(Icons.feedback),
                    onPressed: _navigateToSignIn,
                  ),
              ],
            ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.recycling),
            label: 'Requests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
