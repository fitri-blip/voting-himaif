import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin_provider.dart';

class KelolaPemilihScreen extends StatefulWidget {
  const KelolaPemilihScreen({super.key});
  @override
  State<KelolaPemilihScreen> createState() => _KelolaPemilihScreenState();
}

class _KelolaPemilihScreenState extends State<KelolaPemilihScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<AdminProvider>().loadVoters());
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (_, ap, __) {
        return Container(
          decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF415A77)])),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withValues(alpha: 0.1))),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  _chip('Total', '${ap.totalVoters}', const Color(0xFF6C63FF)),
                  _chip('Sudah', '${ap.votedCount}', const Color(0xFF00BFA5)),
                  _chip('Belum', '${ap.notVotedCount}', const Color(0xFFFFB74D)),
                ]),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: ap.voters.length,
                  itemBuilder: (_, i) {
                    final v = ap.voters[i];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withValues(alpha: 0.1))),
                      child: ListTile(
                        leading: CircleAvatar(backgroundColor: v.hasVoted ? const Color(0xFF00BFA5).withValues(alpha: 0.3) : const Color(0xFFFFB74D).withValues(alpha: 0.3), child: Icon(v.hasVoted ? Icons.check_circle : Icons.cancel, color: v.hasVoted ? const Color(0xFF00BFA5) : const Color(0xFFFFB74D))),
                        title: Text(v.name, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                        subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(v.email, style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.6))),
                          Text(v.hasVoted ? 'Sudah memilih' : 'Belum memilih', style: TextStyle(fontSize: 11, color: v.hasVoted ? const Color(0xFF00BFA5) : const Color(0xFFFFB74D), fontWeight: FontWeight.w500)),
                        ]),
                        trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.redAccent, size: 20), onPressed: () => ap.deleteVoter(v.id)),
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

  Widget _chip(String label, String value, Color color) {
    return Column(children: [
      Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
      Text(label, style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.6))),
    ]);
  }
}