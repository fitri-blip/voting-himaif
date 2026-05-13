import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/vote_provider.dart';

class VotingScreen extends StatefulWidget {
  const VotingScreen({super.key});
  @override
  State<VotingScreen> createState() => _VotingScreenState();
}

class _VotingScreenState extends State<VotingScreen> {
  String? selectedId;

  @override
  void initState() {
    super.initState();
    final vp = context.read<VoteProvider>();
    vp.loadCandidates();
    vp.setOnVoteSuccess(() {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Voting berhasil! Terima kasih.'),
            backgroundColor: const Color(0xFF6C63FF),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        );
        setState(() => selectedId = null);
      }
    });
  }

  Future<void> confirmVote() async {
    if (selectedId == null) return;
    final auth = context.read<AuthProvider>();
    final user = auth.currentUser;
    if (user == null || user.hasVoted) return;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: const Color(0xFF1B2838),
        title: const Text('Konfirmasi Voting', style: TextStyle(color: Colors.white)),
        content: const Text('Pilihan Anda tidak dapat diubah.', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C63FF),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('Konfirmasi', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (ok == true && mounted) {
      await context.read<VoteProvider>().castVote(user.id, selectedId!, auth);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final vp = context.watch<VoteProvider>();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF415A77)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              if (user?.hasVoted == true)
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFE040FB)]),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.check_circle_rounded, color: Colors.white, size: 28),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Anda sudah memberikan suara. Terima kasih!',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              const Padding(
                padding: EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: Text(
                  'Voting',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2),
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(24, 4, 24, 16),
                child: Text('Ketuk untuk memilih kandidat', style: TextStyle(color: Colors.white54, fontSize: 14)),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.62,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: vp.candidates.length,
                  itemBuilder: (context, i) {
                    final c = vp.candidates[i];
                    final sel = selectedId == c.id;
                    final disabled = user?.hasVoted == true;

                    return GestureDetector(
                      onTap: disabled ? null : () => setState(() => selectedId = c.id),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: sel ? const Color(0xFF6C63FF).withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.08),
                          border: Border.all(
                            color: sel ? const Color(0xFF6C63FF) : Colors.white.withValues(alpha: 0.15),
                            width: sel ? 2.5 : 1,
                          ),
                          boxShadow: sel
                              ? [BoxShadow(color: const Color(0xFF6C63FF).withValues(alpha: 0.5), blurRadius: 25)]
                              : [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 15)],
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                                    child: c.localImage.isNotEmpty
                                        ? Image.asset(c.localImage, fit: BoxFit.cover, width: double.infinity,
                                            errorBuilder: (context, error, stackTrace) => buildPlaceholder(c.name))
                                        : buildPlaceholder(c.name),
                                  ),
                                  if (sel)
                                    Positioned(
                                      top: 10,
                                      right: 10,
                                      child: Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFE040FB)]),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(Icons.check, color: Colors.white, size: 18),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(c.name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                                        maxLines: 1, overflow: TextOverflow.ellipsis),
                                    const SizedBox(height: 2),
                                    if (c.vision.isNotEmpty)
                                      Text(c.vision,
                                          style: TextStyle(fontSize: 8, color: Colors.white.withValues(alpha: 0.6), fontStyle: FontStyle.italic),
                                          maxLines: 2, overflow: TextOverflow.ellipsis),
                                    const Spacer(),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFE040FB)]),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text('${c.voteCount} suara',
                                          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (user?.hasVoted == false)
                Container(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: selectedId != null ? confirmVote : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedId != null ? const Color(0xFF6C63FF) : Colors.grey.shade700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        elevation: selectedId != null ? 12 : 0,
                      ),
                      child: const Text('Konfirmasi Pilihan',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPlaceholder(String name) {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF4A148C)])),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
              child: Center(
                child: Text(name.isNotEmpty ? name[0].toUpperCase() : '?',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 4),
            Text(name, style: TextStyle(fontSize: 10, color: Colors.white.withValues(alpha: 0.7))),
          ],
        ),
      ),
    );
  }
}