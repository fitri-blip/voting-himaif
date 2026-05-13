import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/vote_provider.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});
  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<VoteProvider>().loadVoteRecords());
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final vp = context.watch<VoteProvider>();
    final userVotes = vp.voteRecords.where((r) => r.userId == user?.id).toList();
    final votedCandidate = user?.votedCandidateId != null ? vp.getCandidateById(user!.votedCandidateId!) : null;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF415A77)])),
        child: SafeArea(
          child: user?.hasVoted == true && votedCandidate != null
              ? SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Riwayat Voting', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2)),
                  const SizedBox(height: 4),
                  const Text('Hasil pilihan Anda', style: TextStyle(color: Colors.white54, fontSize: 14)),
                  const SizedBox(height: 28),
                  // Card pilihan
                  Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(28), gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFE040FB)]), boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withValues(alpha: 0.5), blurRadius: 30, offset: const Offset(0, 12))]),
                    child: Column(children: [
                      ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(28)), child: votedCandidate.localImage.isNotEmpty ? Image.asset(votedCandidate.localImage, height: 200, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _placeholder()) : _placeholder()),
                      Padding(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.3), shape: BoxShape.circle), child: const Icon(Icons.check_circle, color: Colors.white, size: 22)), const SizedBox(width: 12), const Expanded(child: Text('Anda Memilih:', style: TextStyle(fontSize: 15, color: Colors.white70)))]),
                        const SizedBox(height: 8),
                        Text(votedCandidate.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
                        if (votedCandidate.vision.isNotEmpty) ...[const SizedBox(height: 16), const Divider(color: Colors.white24), const SizedBox(height: 12), Row(children: [const Icon(Icons.visibility, color: Colors.white70, size: 18), const SizedBox(width: 8), const Text('Visi', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]), const SizedBox(height: 4), Text(votedCandidate.vision, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), height: 1.5))],
                        if (votedCandidate.mission.isNotEmpty) ...[const SizedBox(height: 12), Row(children: [const Icon(Icons.flag, color: Colors.white70, size: 18), const SizedBox(width: 8), const Text('Misi', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]), const SizedBox(height: 4), Text(votedCandidate.mission, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), height: 1.5))],
                      ])),
                    ]),
                  ),
                  const SizedBox(height: 24),
                  // Waktu voting
                  if (userVotes.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withValues(alpha: 0.15))),
                      child: Row(children: [
                        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFF6C63FF).withValues(alpha: 0.3), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.access_time_rounded, color: Colors.white)),
                        const SizedBox(width: 14),
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Waktu Voting', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)), Text('${userVotes.first.timestamp.day}/${userVotes.first.timestamp.month}/${userVotes.first.timestamp.year} ${userVotes.first.timestamp.hour}:${userVotes.first.timestamp.minute.toString().padLeft(2, '0')} WIB', style: TextStyle(color: Colors.white.withValues(alpha: 0.6)))])]),
                    ),
                ]))
              : Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(width: 100, height: 100, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), shape: BoxShape.circle), child: const Icon(Icons.history_rounded, size: 50, color: Colors.white54)),
                  const SizedBox(height: 20),
                  const Text('Belum ada riwayat voting', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                  const SizedBox(height: 8),
                  const Text('Anda belum melakukan voting', style: TextStyle(color: Colors.white38)),
                ])),
        ),
      ),
    );
  }

  Widget _placeholder() => Container(height: 200, decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF4A148C)])), child: Center(child: Icon(Icons.person, size: 80, color: Colors.white.withValues(alpha: 0.4))));
}