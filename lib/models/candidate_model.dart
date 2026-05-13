class CandidateModel {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String localImage; // Untuk gambar lokal (jika ada)
  final int voteCount;
  final String vision;
  final String mission;
  final bool useLocalImage; // true = pakai gambar lokal, false = pakai URL

  CandidateModel({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl = '',
    this.localImage = '',
    this.voteCount = 0,
    this.vision = '',
    this.mission = '',
    this.useLocalImage = false,
  });

  CandidateModel copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    String? localImage,
    int? voteCount,
    String? vision,
    String? mission,
    bool? useLocalImage,
  }) {
    return CandidateModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      localImage: localImage ?? this.localImage,
      voteCount: voteCount ?? this.voteCount,
      vision: vision ?? this.vision,
      mission: mission ?? this.mission,
      useLocalImage: useLocalImage ?? this.useLocalImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'localImage': localImage,
      'voteCount': voteCount,
      'vision': vision,
      'mission': mission,
      'useLocalImage': useLocalImage,
    };
  }

  factory CandidateModel.fromJson(Map<String, dynamic> json) {
    return CandidateModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      localImage: json['localImage'] ?? '',
      voteCount: json['voteCount'] ?? 0,
      vision: json['vision'] ?? '',
      mission: json['mission'] ?? '',
      useLocalImage: json['useLocalImage'] ?? false,
    );
  }
}