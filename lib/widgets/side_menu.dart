import 'package:flutter/material.dart';

class SideMenu extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const SideMenu({super.key, required this.selectedIndex, required this.onItemSelected});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A237E), Color(0xFF4A148C), Color(0xFF6A1B9A)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      width: 70, height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.admin_panel_settings, size: 36, color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    const Text('Admin Panel', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                    Text('E-Voting App', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _menuItem(Icons.dashboard_rounded, 'Dashboard', 0),
              _menuItem(Icons.people_rounded, 'Kelola Kandidat', 1),
              _menuItem(Icons.group_rounded, 'Kelola Pemilih', 2),
              _menuItem(Icons.bar_chart_rounded, 'Hasil Voting', 3),
              _menuItem(Icons.settings_rounded, 'Pengaturan', 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String title, int index) {
    final sel = selectedIndex == index;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        leading: Icon(icon, color: sel ? Colors.white : Colors.white70),
        title: Text(title, style: TextStyle(color: sel ? Colors.white : Colors.white70, fontWeight: sel ? FontWeight.bold : FontWeight.normal)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        tileColor: sel ? Colors.white.withValues(alpha: 0.2) : Colors.transparent,
        onTap: () => onItemSelected(index),
      ),
    );
  }
}