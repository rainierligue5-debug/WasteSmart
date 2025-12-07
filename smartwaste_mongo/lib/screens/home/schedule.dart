import 'package:flutter/material.dart';

class SchedulePage extends StatelessWidget {
  final List<Map<String, String>> userRequests;

  const SchedulePage({super.key, required this.userRequests});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
          child: Text(
            'Schedule',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade800,
            ),
          ),
        ),
        Expanded(
          child: userRequests.isEmpty
              ? Center(
                  child: Text(
                    'No requests yet.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade500,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: userRequests.length,
                  itemBuilder: (context, index) {
                    final request = userRequests[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      child: ListTile(
                        leading: Icon(
                          Icons.hourglass_top,
                          color: Colors.orange,
                        ),
                        title: Text(request['wasteType'] ?? 'Unknown Type'),
                        subtitle: Text(
                          'Date: ${request['pickupDate'] ?? 'No date'}\n'
                          'Time: ${request['pickupTime'] ?? 'No time'}\n'
                          'Quantity: ${request['quantity'] ?? 'N/A'} bags\n'
                          'Status: Pending',
                        ),
                        isThreeLine: true,
                        trailing: const Text(
                          'PENDING',
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
        const SizedBox(height: 80),
      ],
    );
  }
}
