import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/vote_provider.dart';

class KandidatScreen extends StatefulWidget {
  const KandidatScreen({super.key});
  @override
  State<KandidatScreen> createState() => _KandidatScreenState();
}

class _KandidatScreenState extends State<KandidatScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<VoteProvider>().loadCandidates());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF415A77)]),
        ),
        child: SafeArea(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Padding(padding: EdgeInsets.fromLTRB(24, 20, 24, 0), child: Text('Kandidat', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2))),
            const Padding(padding: EdgeInsets.fromLTRB(24, 4, 24, 20), child: Text('Pilih pemimpin terbaik untuk masa depan', style: TextStyle(color: Colors.white54, fontSize: 14))),
            Expanded(
              child: Consumer<VoteProvider>(
                builder: (_, vp, __) {
                  if (vp.isLoading) return const Center(child: CircularProgressIndicator(color: Colors.white));
                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.65, crossAxisSpacing: 16, mainAxisSpacing: 16),
                    itemCount: vp.candidates.length,
                    itemBuilder: (_, i) => _buildCard(vp.candidates[i]),
                  );
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildCard(dynamic c) {
    return GestureDetector(
      onTap: () => _showDetail(c),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Colors.white.withValues(alpha: 0.08),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15), width: 1),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: Column(children: [
          // Foto
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(23)),
              child: c.localImage != null && c.localImage.toString().isNotEmpty
                  ? Image.asset(c.localImage, fit: BoxFit.cover, width: double.infinity, errorBuilder: (_, __, ___) => _placeholder(c.name))
                  : _placeholder(c.name),
            ),
          ),
          // Info
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(c.name ?? '', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 3),
                if (c.vision != null && c.vision.toString().isNotEmpty)
                  Text(c.vision, style: TextStyle(fontSize: 9, color: Colors.white.withValues(alpha: 0.7), fontStyle: FontStyle.italic), maxLines: 2, overflow: TextOverflow.ellipsis),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFE040FB)]),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withValues(alpha: 0.4), blurRadius: 8)],
                  ),
                  child: Text('${c.voteCount} suara', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _placeholder(String name) {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF4A148C)])),
      child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 50, height: 50, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle), child: Center(child: Text(name.isNotEmpty ? name[0].toUpperCase() : '?', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)))),
        const SizedBox(height: 6),
        Text(name, style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.8), fontWeight: FontWeight.bold)),
      ])),
    );
  }

  void _showDetail(dynamic c) {
    showModalBottomSheet(
      context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (_) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1B2838), Color(0xFF0D1B2A)]),
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Container(width: 50, height: 4, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: c.localImage != null && c.localImage.toString().isNotEmpty
                  ? Image.asset(c.localImage, height: 220, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _detailPlaceholder())
                  : _detailPlaceholder(),
            ),
            const SizedBox(height: 20),
            Text(c.name ?? '', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 8),
            if (c.description != null && c.description.toString().isNotEmpty)
              Text(c.description, style: TextStyle(fontSize: 15, color: Colors.white.withValues(alpha: 0.8), height: 1.5)),
            if (c.vision != null && c.vision.toString().isNotEmpty) ...[
              const SizedBox(height: 20), Divider(color: Colors.white.withValues(alpha: 0.2)), const SizedBox(height: 12),
              Row(children: [Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF6C63FF).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.visibility_rounded, color: Color(0xFF6C63FF), size: 20)), const SizedBox(width: 10), const Text('Visi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white))]),
              const SizedBox(height: 6),
              Text(c.vision, style: TextStyle(fontSize: 15, color: Colors.white.withValues(alpha: 0.8), height: 1.5)),
            ],
            if (c.mission != null && c.mission.toString().isNotEmpty) ...[
              const SizedBox(height: 16),
              Row(children: [Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFFE040FB).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.flag_rounded, color: Color(0xFFE040FB), size: 20)), const SizedBox(width: 10), const Text('Misi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white))]),
              const SizedBox(height: 6),
              Text(c.mission, style: TextStyle(fontSize: 15, color: Colors.white.withValues(alpha: 0.8), height: 1.5)),
            ],
            const SizedBox(height: 30),
          ]),
        ),
      ),
    );
  }

  Widget _detailPlaceholder() => Container(height: 220, decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFE040FB)])), child: Center(child: Icon(Icons.person, size: 80, color: Colors.white.withValues(alpha: 0.5))));
}