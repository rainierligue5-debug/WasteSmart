import 'package:flutter/material.dart';

typedef NavigateToRequests = void Function();

class HomePageContent extends StatelessWidget {
  final NavigateToRequests navigateToRequests;
  final List<Map<String, String>> userRequests;

  // Next pickup placeholder
  final Map<String, String>? nextPickup = null;

  final Map<String, String> regularSchedule = const {
    'date': 'Every Thursday & Monday',
    'details': 'Standard collection times for your zone',
    'icon': 'truck',
  };

  const HomePageContent({
    super.key,
    required this.navigateToRequests,
    required this.userRequests,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasActiveRequests = userRequests.isNotEmpty;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        16,
        32,
        16,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const SizedBox(height: 32),
          _buildRequestButton(context),
          if (hasActiveRequests) ...[
            const SizedBox(height: 24),
            _buildMyRequestsSection(context),
          ],
          const SizedBox(height: 24),
          _buildCollectionScheduleSection(),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hello!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                const Text(
                  'Welcome back',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(width: 4),
                Icon(Icons.recycling, color: Colors.green.shade600),
              ],
            ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.notifications_none, size: 24),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildRequestButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: navigateToRequests,
        icon: const Icon(Icons.recycling, color: Colors.white),
        label: const Text(
          'Request Collection',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4CAF50),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
        ),
      ),
    );
  }

  Widget _buildMyRequestsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'My Requests',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: userRequests.length,
          itemBuilder: (context, index) {
            return _buildRequestCard(userRequests[index]);
          },
        ),
        const SizedBox(height: 12),
        Center(
          child: TextButton(
            onPressed: navigateToRequests,
            child: const Text(
              'View All Requests',
              style: TextStyle(
                color: Color(0xFF4CAF50),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRequestCard(Map<String, String> request) {
    IconData icon;
    Color iconColor;
    Color statusColor;
    Color statusTextColor;

    if (request['icon'] == 'clock') {
      icon = Icons.access_time;
      iconColor = Colors.orange;
      statusColor = Colors.yellow.shade100;
      statusTextColor = Colors.orange.shade700;
    } else {
      icon = Icons.check_circle_outline;
      iconColor = Colors.green;
      statusColor = Colors.green.shade100;
      statusTextColor = Colors.green.shade700;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: iconColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(icon, color: iconColor),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${request['type']} Request (${request['quantity']})',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            request['time'] ?? 'Not set',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  request['status'] ?? 'requested',
                  style: TextStyle(
                    color: statusTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCollectionScheduleSection() {
    final Widget nextPickupWidget = nextPickup != null
        ? _buildScheduleCard(nextPickup!)
        : _buildScheduleCard({
            'date': 'None',
            'details': 'No upcoming special pickups scheduled.',
            'icon': 'calendar',
          }, isPlaceholder: true);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Collection Schedule',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        nextPickupWidget,
        _buildScheduleCard(regularSchedule),
      ],
    );
  }

  Widget _buildScheduleCard(
    Map<String, String> data, {
    bool isPlaceholder = false,
  }) {
    IconData icon;
    Color color;

    if (isPlaceholder) {
      icon = Icons.event_busy;
      color = Colors.red.shade400;
    } else if (data['icon'] == 'calendar') {
      icon = Icons.calendar_today;
      color = Colors.green;
    } else {
      icon = Icons.local_shipping;
      color = Colors.green;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isPlaceholder
                          ? 'Next Special Pickup'
                          : (data['icon'] == 'calendar'
                                ? 'Next Pickup'
                                : 'Regular Schedule'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data['date']!,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: isPlaceholder
                            ? Colors.red.shade700
                            : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data['details']!,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
