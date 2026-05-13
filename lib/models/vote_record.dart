class VoteRecord {
  final String id;
  final String userId;
  final String candidateId;
  final DateTime timestamp;

  VoteRecord({
    required this.id,
    required this.userId,
    required this.candidateId,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'candidateId': candidateId,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory VoteRecord.fromJson(Map<String, dynamic> json) {
    return VoteRecord(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      candidateId: json['candidateId'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
    );
  }
}