import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/side_menu.dart';
import '../login_screen.dart';
import 'admin_dashboard.dart';
import 'kelola_kandidat_screen.dart';
import 'kelola_pemilih_screen.dart';
import 'hasil_voting_screen.dart';
import 'pengaturan_screen.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});
  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    AdminDashboard(), KelolaKandidatScreen(), KelolaPemilihScreen(),
    HasilVotingScreen(), PengaturanScreen(),
  ];

  final List<String> _titles = const [
    'Dashboard', 'Kelola Kandidat', 'Kelola Pemilih', 'Hasil Voting', 'Pengaturan',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF4A148C)]),
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (v) {
              if (v == 'logout') {
                context.read<AuthProvider>().logout();
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'profile', child: Text(context.watch<AuthProvider>().currentUser?.name ?? 'Admin')),
              const PopupMenuDivider(),
              const PopupMenuItem(value: 'logout', child: Text('Logout', style: TextStyle(color: Colors.red))),
            ],
          ),
        ],
      ),
      drawer: SideMenu(
        selectedIndex: _selectedIndex,
        onItemSelected: (i) {
          setState(() => _selectedIndex = i);
          Navigator.pop(context);
        },
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFFF5F7FA), Color(0xFFE8EAF6)]),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: _screens[_selectedIndex],
        ),
      ),
    );
  }
}