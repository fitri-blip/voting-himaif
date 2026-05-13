import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/vote_provider.dart';
import '../../models/candidate_model.dart';

class KelolaKandidatScreen extends StatefulWidget {
  const KelolaKandidatScreen({super.key});
  @override
  State<KelolaKandidatScreen> createState() => _KelolaKandidatScreenState();
}

class _KelolaKandidatScreenState extends State<KelolaKandidatScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<VoteProvider>().loadCandidates());
  }

  void _dialog({CandidateModel? c}) {
    final name = TextEditingController(text: c?.name ?? '');
    final desc = TextEditingController(text: c?.description ?? '');
    final visi = TextEditingController(text: c?.vision ?? '');
    final misi = TextEditingController(text: c?.mission ?? '');
    final localImg = TextEditingController(text: c?.localImage ?? '');

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (_, setSt) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: const Color(0xFF1B2838),
          title: Text(c != null ? 'Edit Kandidat' : 'Tambah Kandidat', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (c?.localImage != null && c!.localImage.isNotEmpty)
                  Container(
                    width: 100, height: 100,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withValues(alpha: 0.2))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(c.localImage, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.person, size: 50, color: Colors.white54)),
                    ),
                  ),
                _tf(name, 'Nama', Icons.person),
                const SizedBox(height: 12),
                _tf(localImg, 'Path Gambar', Icons.image, onChanged: (_) => setSt(() {})),
                const SizedBox(height: 12),
                _tf(visi, 'Visi', Icons.visibility, maxLines: 2),
                const SizedBox(height: 12),
                _tf(misi, 'Misi', Icons.flag, maxLines: 2),
                const SizedBox(height: 12),
                _tf(desc, 'Deskripsi', Icons.description, maxLines: 3),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal', style: TextStyle(color: Colors.white54))),
            ElevatedButton(
              onPressed: () {
                final vp = context.read<VoteProvider>();
                final newC = CandidateModel(id: c?.id ?? DateTime.now().millisecondsSinceEpoch.toString(), name: name.text.trim(), description: desc.text.trim(), localImage: localImg.text.trim(), useLocalImage: true, vision: visi.text.trim(), mission: misi.text.trim(), voteCount: c?.voteCount ?? 0);
                if (c != null) { vp.updateCandidate(newC); } else { vp.addCandidate(newC); }
                Navigator.pop(ctx);
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C63FF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              child: Text(c != null ? 'Update' : 'Simpan', style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tf(TextEditingController ctrl, String label, IconData icon, {int maxLines = 1, Function(String)? onChanged}) {
    return TextField(
      controller: ctrl, maxLines: maxLines, onChanged: onChanged,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label, labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
        prefixIcon: Icon(icon, color: const Color(0xFF6C63FF)),
        filled: true, fillColor: Colors.white.withValues(alpha: 0.08),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 2)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<VoteProvider>(
      builder: (_, vp, __) {
        return Container(
          decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF415A77)])),
          child: Stack(
            children: [
              ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
                itemCount: vp.candidates.length,
                itemBuilder: (_, i) {
                  final c = vp.candidates[i];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withValues(alpha: 0.1))),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: CircleAvatar(radius: 28, backgroundColor: const Color(0xFF6C63FF).withValues(alpha: 0.3), backgroundImage: c.localImage.isNotEmpty ? AssetImage(c.localImage) : null, child: c.localImage.isEmpty ? const Icon(Icons.person, color: Colors.white) : null),
                      title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                      subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(c.description.length > 30 ? '${c.description.substring(0, 30)}...' : c.description, style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.6))),
                        if (c.vision.isNotEmpty) Text('${c.vision.length > 35 ? '${c.vision.substring(0, 35)}...' : c.vision}', style: TextStyle(fontSize: 10, color: const Color(0xFF6C63FF).withValues(alpha: 0.8), fontStyle: FontStyle.italic)),
                        Text('Vote: ${c.voteCount}', style: const TextStyle(fontSize: 11, color: Color(0xFFE040FB), fontWeight: FontWeight.w600)),
                      ]),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(icon: const Icon(Icons.edit, color: Color(0xFF6C63FF), size: 20), onPressed: () => _dialog(c: c)),
                        IconButton(icon: const Icon(Icons.delete, color: Colors.redAccent, size: 20), onPressed: () => vp.deleteCandidate(c.id)),
                      ]),
                    ),
                  );
                },
              ),
              Positioned(bottom: 20, right: 20, child: FloatingActionButton(backgroundColor: const Color(0xFF6C63FF), onPressed: () => _dialog(), child: const Icon(Icons.add, color: Colors.white))),
            ],
          ),
        );
      },
    );
  }
}