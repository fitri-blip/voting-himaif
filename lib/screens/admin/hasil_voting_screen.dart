import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/vote_provider.dart';

class HasilVotingScreen extends StatefulWidget {
  const HasilVotingScreen({super.key});
  @override
  State<HasilVotingScreen> createState() => _HasilVotingScreenState();
}

class _HasilVotingScreenState extends State<HasilVotingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<VoteProvider>().loadCandidates());
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<VoteProvider>(
      builder: (_, vp, __) {
        final sorted = vp.getSortedCandidatesByVotes();
        final total = sorted.fold<int>(0, (s, c) => s + c.voteCount);
        return Container(
          decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF415A77)])),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFE040FB)]), borderRadius: BorderRadius.circular(24)),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  _stat('Total Suara', '$total', Icons.how_to_vote, Colors.white),
                  _stat('Kandidat', '${sorted.length}', Icons.people, Colors.white),
                  _stat('Unggul', sorted.isNotEmpty ? sorted.first.name : '-', Icons.emoji_events, const Color(0xFFFFD700)),
                ]),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: sorted.length,
                  itemBuilder: (_, i) {
                    final c = sorted[i];
                    final pct = total > 0 ? (c.voteCount / total * 100) : 0.0;
                    final lead = i == 0 && c.voteCount > 0;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: lead ? const Color(0xFFFFD700) : Colors.white.withValues(alpha: 0.1), width: lead ? 2 : 1),
                        boxShadow: lead ? [BoxShadow(color: const Color(0xFFFFD700).withValues(alpha: 0.3), blurRadius: 16)] : null,
                      ),
                      child: Column(
                        children: [
                          Row(children: [
                            Container(width: 30, height: 30, decoration: BoxDecoration(color: lead ? const Color(0xFFFFD700) : const Color(0xFF6C63FF).withValues(alpha: 0.3), shape: BoxShape.circle), child: Center(child: Text('${i + 1}', style: TextStyle(color: lead ? Colors.black : Colors.white, fontWeight: FontWeight.bold)))),
                            const SizedBox(width: 12),
                            if (lead) const Icon(Icons.emoji_events, color: Color(0xFFFFD700)),
                            const SizedBox(width: 8),
                            Expanded(child: Text(c.name, style: TextStyle(fontWeight: FontWeight.bold, color: lead ? const Color(0xFFFFD700) : Colors.white))),
                            Text('${c.voteCount} suara', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.8))),
                          ]),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(value: pct / 100, minHeight: 8, backgroundColor: Colors.white.withValues(alpha: 0.1), color: lead ? const Color(0xFFFFD700) : const Color(0xFF6C63FF)),
                          ),
                          const SizedBox(height: 4),
                          Text('${pct.toStringAsFixed(1)}%', style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.5))),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _stat(String label, String value, IconData icon, Color color) {
    return Column(children: [
      Icon(icon, color: color, size: 24),
      const SizedBox(height: 4),
      Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
      Text(label, style: TextStyle(fontSize: 10, color: color.withValues(alpha: 0.8))),
    ]);
  }
}