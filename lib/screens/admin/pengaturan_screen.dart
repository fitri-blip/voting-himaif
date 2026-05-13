import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/vote_provider.dart';
import '../login_screen.dart';

class PengaturanScreen extends StatefulWidget {
  const PengaturanScreen({super.key});
  @override
  State<PengaturanScreen> createState() => _PengaturanScreenState();
}

class _PengaturanScreenState extends State<PengaturanScreen> {
  bool _votingAktif = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF415A77)])),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 10),
            const Text('Pengaturan', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 20),
            // Voting Aktif
            Container(
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withValues(alpha: 0.1))),
              child: SwitchListTile(
                title: const Text('Voting Aktif', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
                subtitle: Text(_votingAktif ? 'Pemilih dapat melakukan voting' : 'Voting dinonaktifkan', style: TextStyle(color: Colors.white.withValues(alpha: 0.6))),
                value: _votingAktif,
                activeColor: const Color(0xFF6C63FF),
                onChanged: (v) => setState(() => _votingAktif = v),
                secondary: Icon(_votingAktif ? Icons.toggle_on : Icons.toggle_off, color: _votingAktif ? const Color(0xFF00BFA5) : Colors.white54, size: 32),
              ),
            ),
            const SizedBox(height: 20),
            // Reset & Logout
            Container(
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withValues(alpha: 0.1))),
              child: Column(children: [
                ListTile(
                  leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFFFFB74D).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.refresh_rounded, color: Color(0xFFFFB74D))),
                  title: const Text('Reset Voting', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
                  subtitle: Text('Hapus semua data voting', style: TextStyle(color: Colors.white.withValues(alpha: 0.6))),
                  onTap: () async {
                    final ok = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)), backgroundColor: const Color(0xFF1B2838),
                      title: const Text('Reset Voting', style: TextStyle(color: Colors.white)),
                      content: const Text('Semua data voting akan dihapus.', style: TextStyle(color: Colors.white70)),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal', style: TextStyle(color: Colors.white54))),
                        ElevatedButton(onPressed: () => Navigator.pop(ctx, true), style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent), child: const Text('Reset', style: TextStyle(color: Colors.white))),
                      ],
                    ));
                    if (ok == true && mounted) {
                      context.read<VoteProvider>().resetAllVotes();
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Data direset'), backgroundColor: Color(0xFFFFB74D)));
                    }
                  },
                ),
                const Divider(color: Colors.white12, height: 1),
                ListTile(
                  leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.logout_rounded, color: Colors.redAccent)),
                  title: const Text('Logout', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.redAccent)),
                  subtitle: Text('Keluar dari akun admin', style: TextStyle(color: Colors.white.withValues(alpha: 0.6))),
                  onTap: () async {
                    final ok = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)), backgroundColor: const Color(0xFF1B2838),
                      title: const Text('Logout', style: TextStyle(color: Colors.white)),
                      content: const Text('Apakah Anda yakin?', style: TextStyle(color: Colors.white70)),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal', style: TextStyle(color: Colors.white54))),
                        ElevatedButton(onPressed: () => Navigator.pop(ctx, true), style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent), child: const Text('Logout', style: TextStyle(color: Colors.white))),
                      ],
                    ));
                    if (ok == true && mounted) {
                      await context.read<AuthProvider>().logout();
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                    }
                  },
                ),
              ]),
            ),
            const SizedBox(height: 30),
            Center(child: Text('E-Voting App v1.0', style: TextStyle(color: Colors.white.withValues(alpha: 0.3), fontSize: 12))),
          ]),
        ),
      ),
    );
  }
}