import 'package:flutter/material.dart';
import 'package:smartwaste_mongo/services/api.dart';
import 'package:smartwaste_mongo/services/auth.dart';
import '../../models/request.dart';

// Callback type for Home to receive new request
typedef OnRequestSubmitted = void Function(Map<String, String> requestData);

class RequestPage extends StatefulWidget {
  final OnRequestSubmitted onRequestSubmitted;

  const RequestPage({super.key, required this.onRequestSubmitted});

  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedWasteType;
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  final List<Map<String, String>> _mockAddresses = const [
    {
      'line1': '123 Green Street, Apt 4B',
      'line2': 'Westview District',
      'isDefault': 'true',
    },
    {
      'line1': '456 Blue Avenue',
      'line2': 'Eastside Manor',
      'isDefault': 'false',
    },
  ];
  Map<String, String>? _selectedAddress;

  final List<String> _wasteTypes = [
    'Recyclables',
    'Non-Recyclables',
    'Hazardous',
    'Organic',
  ];

  @override
  void initState() {
    super.initState();
    _selectedAddress = _mockAddresses.firstWhere(
      (a) => a['isDefault'] == 'true',
    );
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  // --- Submission Logic ---
  void _submitRequest() async {
    if (!_formKey.currentState!.validate() ||
        _selectedWasteType == null ||
        _selectedDate == null ||
        _selectedTime == null ||
        _selectedAddress == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields.')),
      );
      return;
    }

    final authService = AuthService();
    final loggedInUser = await authService.getUser();

    if (loggedInUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You must be logged in to submit a request.'),
        ),
      );
      return;
    }

    Request newRequest = Request(
      id: '', // backend generates ID
      customerId: loggedInUser.id,
      typeOfWaste: _selectedWasteType!.toLowerCase(),
      status: 'requested',
      quantity: int.parse(_quantityController.text),
      pickupAddress:
          '${_selectedAddress!['line1']}, ${_selectedAddress!['line2']}',
      preferredDate: _selectedDate!,
      preferredTime: _selectedTime!.format(context),
      notes: _notesController.text.trim(),
    );

    print("Request JSON: ${newRequest.toJson()}"); // debug log

    final res = await ApiService.createPickup(newRequest.toJson());

    if (res != null && res['success'] == true) {
      // Send request back to Home safely as Strings
      widget.onRequestSubmitted(
        newRequest.toJson().map((k, v) => MapEntry(k, v.toString())),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Request Submitted Successfully!')),
      );

      // Reset form
      _formKey.currentState!.reset();
      setState(() {
        _selectedWasteType = null;
        _selectedDate = null;
        _selectedTime = null;
        _quantityController.clear();
        _notesController.clear();
        _selectedAddress = _mockAddresses.firstWhere(
          (a) => a['isDefault'] == 'true',
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to submit request. ${res != null ? res['error'] : ''}',
          ),
        ),
      );
    }
  }

  // --- Address Selection Modal ---
  Future<void> _showAddressSelection(BuildContext context) async {
    final Map<String, String>? result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select Pickup Address',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ..._mockAddresses.map((address) {
                return Card(
                  elevation: 0.5,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Icon(
                      Icons.location_on,
                      color: _selectedAddress == address
                          ? Colors.green
                          : Colors.grey,
                    ),
                    title: Text(address['line1']!),
                    subtitle: Text(address['line2']!),
                    trailing: _selectedAddress == address
                        ? const Icon(Icons.check, color: Colors.green)
                        : null,
                    onTap: () => Navigator.pop(context, address),
                  ),
                );
              }),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.add_location_alt, color: Colors.green),
                  label: const Text(
                    'Add New Address',
                    style: TextStyle(color: Colors.green),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    if (result != null) {
      setState(() {
        _selectedAddress = result;
      });
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 16.0),

                  // Type of Waste
                  const Text(
                    'Type of Waste *',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8.0),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Select waste type',
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 16,
                      ),
                    ),
                    initialValue: _selectedWasteType,
                    items: _wasteTypes.map((String type) {
                      return DropdownMenuItem<String>(
                        value: type,
                        child: Text(type),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() => _selectedWasteType = newValue);
                    },
                    validator: (value) =>
                        value == null ? 'Please select a waste type' : null,
                  ),

                  const SizedBox(height: 24.0),

                  // Quantity
                  const Text(
                    'Quantity (Bags) *',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8.0),
                  TextFormField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter amount',
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 16,
                      ),
                      suffixText: 'Bags',
                      suffixStyle: TextStyle(color: Colors.grey),
                    ),
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Enter amount' : null,
                  ),

                  const SizedBox(height: 24.0),

                  // Pickup Address
                  const Text(
                    'Pickup Address *',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8.0),
                  InkWell(
                    onTap: () => _showAddressSelection(context),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Icon(
                            Icons.location_on,
                            color: Colors.green,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _selectedAddress?['line1'] ??
                                    'Select an Address',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                _selectedAddress?['line2'] ?? '',
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                              const SizedBox(height: 4),
                              const Row(
                                children: [
                                  Icon(
                                    Icons.edit,
                                    size: 16,
                                    color: Colors.green,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Change/Select Address',
                                    style: TextStyle(
                                      color: Colors.green,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24.0),

                  // Preferred Date & Time
                  const Text(
                    'Preferred Date & Time *',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8.0),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: InkWell(
                          onTap: _pickDate,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 16,
                              ),
                            ),
                            child: Text(
                              _selectedDate == null
                                  ? 'Select Date'
                                  : '${_selectedDate!.month}/${_selectedDate!.day}/${_selectedDate!.year}',
                              style: TextStyle(
                                color: _selectedDate == null
                                    ? Colors.grey[700]
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16.0),
                      Expanded(
                        child: InkWell(
                          onTap: _pickTime,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 16,
                              ),
                            ),
                            child: Text(
                              _selectedTime == null
                                  ? 'Select Time'
                                  : _selectedTime!.format(context),
                              style: TextStyle(
                                color: _selectedTime == null
                                    ? Colors.grey[700]
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24.0),

                  // Additional Notes
                  const Text(
                    'Additional Notes',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8.0),
                  TextFormField(
                    controller: _notesController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      hintText:
                          'e.g., Leave by the gate, Heavy items included...',
                      hintStyle: TextStyle(color: Colors.grey.shade400),
                    ),
                  ),

                  const SizedBox(height: 32.0),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submitRequest,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Request Collection',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 80.0),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
