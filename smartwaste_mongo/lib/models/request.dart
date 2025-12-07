class Request {
  final String id;
  final String customerId;
  final String typeOfWaste;
  final int quantity;
  final String pickupAddress;
  final DateTime preferredDate;
  final String preferredTime;
  final String notes;
  final String status;

  Request({
    required this.id,
    required this.customerId,
    required this.typeOfWaste,
    required this.quantity,
    required this.pickupAddress,
    required this.preferredDate,
    required this.preferredTime,
    required this.notes,
    required this.status,
  });

  factory Request.fromJson(Map<String, dynamic> json) {
    return Request(
      id: json['_id'] ?? '',
      customerId: json['customerId'] ?? '',
      typeOfWaste: json['typeOfWaste'] ?? '',
      quantity: json['quantity'] ?? 0,
      pickupAddress: json['pickupAddress'] ?? '',
      preferredDate: DateTime.parse(json['preferredDate']),
      preferredTime: json['preferredTime'] ?? '',
      notes: json['notes'] ?? '',
      status: json['status'] ?? 'requested',
    );
  }

  Map<String, dynamic> toJson() => {
    'customerId': customerId,
    'typeOfWaste': typeOfWaste,
    'quantity': quantity,
    'pickupAddress': pickupAddress,
    'preferredDate': preferredDate.toIso8601String(),
    'preferredTime': preferredTime,
    'notes': notes,
    'status': status,
  };
}
