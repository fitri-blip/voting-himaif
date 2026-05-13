class UserModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? address;
  final String role;
  final bool hasVoted;
  final String? votedCandidateId;
  final String? photoUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
    required this.role,
    this.hasVoted = false,
    this.votedCandidateId,
    this.photoUrl,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? role,
    bool? hasVoted,
    String? votedCandidateId,
    String? photoUrl,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      role: role ?? this.role,
      hasVoted: hasVoted ?? this.hasVoted,
      votedCandidateId: votedCandidateId ?? this.votedCandidateId,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'role': role,
      'hasVoted': hasVoted,
      'votedCandidateId': votedCandidateId,
      'photoUrl': photoUrl,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      address: json['address'],
      role: json['role'] ?? 'user',
      hasVoted: json['hasVoted'] ?? false,
      votedCandidateId: json['votedCandidateId'],
      photoUrl: json['photoUrl'],
    );
  }
}