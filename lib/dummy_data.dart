import 'models/user_model.dart';
import 'models/candidate_model.dart';
import 'models/vote_record.dart';

class DummyData {
  static List<UserModel> users = [
    UserModel(id: 'admin1', name: 'Administrator', email: 'admin@voting.com', role: 'admin', hasVoted: false),
    UserModel(id: 'user1', name: 'Andi Saputra', email: 'andi@voting.com', role: 'user', hasVoted: false, phone: '081234567890', address: 'Jl. Merdeka No. 1'),
    UserModel(id: 'user2', name: 'Budi Santoso', email: 'budi@voting.com', role: 'user', hasVoted: true, votedCandidateId: 'c1', phone: '081234567891', address: 'Jl. Sudirman No. 2'),
    UserModel(id: 'user3', name: 'Citra Dewi', email: 'citra@voting.com', role: 'user', hasVoted: false, phone: '081234567892', address: 'Jl. Thamrin No. 3'),
  ];

  static List<CandidateModel> candidates = [
    CandidateModel(
      id: 'c1', name: 'Zaharani Putri',
      description: 'Aktivis muda peduli pendidikan dan pemberdayaan perempuan.',
      localImage: 'assets/images/kandidat1.jpg', useLocalImage: true, voteCount: 5,
      vision: 'Mewujudkan generasi muda yang cerdas dan berdaya saing.',
      mission: 'Meningkatkan akses pendidikan berkualitas dan membuka peluang beasiswa.',
    ),
    CandidateModel(
      id: 'c2', name: 'Intan Purnama',
      description: 'Pengusaha sukses fokus pada pengembangan ekonomi kreatif.',
      localImage: 'assets/images/kandidat2.jpg', useLocalImage: true, voteCount: 3,
      vision: 'Menjadikan ekonomi kreatif sebagai tulang punggung kemajuan.',
      mission: 'Membuka lapangan kerja baru dan mendukung UMKM naik kelas.',
    ),
    CandidateModel(
      id: 'c3', name: 'Dini Aprilianti',
      description: 'Profesional teknologi berkomitmen pada transformasi digital.',
      localImage: 'assets/images/kandidat3.jpg', useLocalImage: true, voteCount: 7,
      vision: 'Transformasi digital untuk pelayanan publik yang lebih baik.',
      mission: 'Mendorong digitalisasi di semua sektor dan meningkatkan literasi teknologi.',
    ),
  ];

  static List<VoteRecord> voteRecords = [
    VoteRecord(id: 'v1', userId: 'user2', candidateId: 'c1', timestamp: DateTime(2024, 6, 15, 10, 30)),
  ];
}