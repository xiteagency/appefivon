import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_decorations.dart';
import '../../main.dart'; // For themeNotifier

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  String _nickname = 'Χρήστης';
  String _emoji = '😊';
  int _age = 14;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nickname = prefs.getString('nickname') ?? 'Χρήστης';
      _emoji = prefs.getString('avatar_emoji') ?? '😊';
      _age = prefs.getInt('age') ?? 14;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
      child: SafeArea(
        child: ListView(padding: const EdgeInsets.all(20), children: [
          const SizedBox(height: 10),
          _buildProfileHeader(),
          const SizedBox(height: 24),
          _buildStatsRow(),
          const SizedBox(height: 24),
          _buildMoodChart(),
          const SizedBox(height: 24),
          _buildAchievements(),
          const SizedBox(height: 24),
          _buildSettings(),
          const SizedBox(height: 100),
        ]),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppDecorations.glassMorphism,
      child: Column(children: [
        Container(width: 80, height: 80,
          decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 20)]),
          child: Center(child: Text(_emoji, style: const TextStyle(fontSize: 40)))),
        const SizedBox(height: 14),
        Text(_nickname, style: GoogleFonts.outfit(fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        Text('$_age χρονών • Μέλος από Μάιο 2026', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
        const SizedBox(height: 16),
        Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(color: AppColors.warmOrange.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Text('🔥', style: TextStyle(fontSize: 16)),
            const SizedBox(width: 6),
            Text('3 μέρες σερί', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.warmOrange)),
          ])),
      ]),
    );
  }

  Widget _buildStatsRow() {
    return Row(children: [
      Expanded(child: _buildStatCard('📝', '12', 'Check-ins')),
      const SizedBox(width: 10),
      Expanded(child: _buildStatCard('🎯', '4', 'Στόχοι')),
      const SizedBox(width: 10),
      Expanded(child: _buildStatCard('🏆', '3', 'Επιτεύγματα')),
    ]);
  }

  Widget _buildStatCard(String emoji, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.glassCard,
      child: Column(children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 8),
        Text(value, style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
      ]),
    );
  }

  Widget _buildMoodChart() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppDecorations.glassMorphism,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Διάθεση εβδομάδας', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 20),
        SizedBox(height: 180, child: LineChart(LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30,
              getTitlesWidget: (val, meta) {
                const days = ['Δε', 'Τρ', 'Τε', 'Πε', 'Πα', 'Σα', 'Κυ'];
                if (val.toInt() >= 0 && val.toInt() < days.length) {
                  return Text(days[val.toInt()], style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted));
                }
                return const Text('');
              })),
          ),
          borderData: FlBorderData(show: false),
          minX: 0, maxX: 6, minY: 0, maxY: 5,
          lineBarsData: [LineChartBarData(
            spots: const [FlSpot(0, 3), FlSpot(1, 4), FlSpot(2, 3.5), FlSpot(3, 4.5), FlSpot(4, 4), FlSpot(5, 3), FlSpot(6, 4.5)],
            isCurved: true,
            gradient: AppColors.primaryGradient,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(show: true, getDotPainter: (s, d, b, i) => FlDotCirclePainter(radius: 4, color: AppColors.primary, strokeWidth: 2, strokeColor: Colors.white)),
            belowBarData: BarAreaData(show: true,
              gradient: LinearGradient(colors: [AppColors.primary.withOpacity(0.2), AppColors.primary.withOpacity(0.0)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
          )],
        ))),
      ]),
    );
  }

  Widget _buildAchievements() {
    final achievements = [
      {'emoji': '🌱', 'title': 'Πρώτο βήμα', 'desc': 'Ολοκλήρωσε το πρώτο check-in', 'unlocked': true},
      {'emoji': '🔥', 'title': '3 μέρες σερί', 'desc': 'Check-in 3 συνεχόμενες μέρες', 'unlocked': true},
      {'emoji': '🎯', 'title': 'Στοχοθέτης', 'desc': 'Δημιούργησε 3 στόχους', 'unlocked': true},
      {'emoji': '💬', 'title': 'Κοινωνικός', 'desc': 'Γράψε στην κοινότητα', 'unlocked': false},
      {'emoji': '🏆', 'title': '7 μέρες σερί', 'desc': 'Μία εβδομάδα check-ins', 'unlocked': false},
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Επιτεύγματα 🏆', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
      const SizedBox(height: 14),
      ...achievements.map((a) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: (a['unlocked'] as bool) ? AppColors.surfaceCard.withOpacity(0.6) : AppColors.surfaceLight.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
          border: (a['unlocked'] as bool) ? Border.all(color: AppColors.warmYellow.withOpacity(0.2)) : null),
        child: Row(children: [
          Text(a['emoji'] as String, style: TextStyle(fontSize: 28, color: (a['unlocked'] as bool) ? null : Colors.grey)),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(a['title'] as String, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600,
              color: (a['unlocked'] as bool) ? AppColors.textPrimary : AppColors.textMuted)),
            Text(a['desc'] as String, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
          ])),
          if (a['unlocked'] as bool) const Icon(Icons.check_circle, color: AppColors.warmYellow, size: 22)
          else Icon(Icons.lock_outline, color: AppColors.textMuted.withOpacity(0.5), size: 20),
        ]),
      )),
    ]);
  }

  Widget _buildSettings() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Ρυθμίσεις', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
      const SizedBox(height: 14),
      
      // Theme Toggle
      GestureDetector(
        onTap: () async {
          final prefs = await SharedPreferences.getInstance();
          final isMinimal = !AppColors.isMinimalTheme;
          await prefs.setBool('is_minimal_theme', isMinimal);
          
          if (isMinimal) {
            AppColors.setMinimalTheme();
          } else {
            AppColors.setDarkTheme();
          }
          themeNotifier.value = isMinimal;
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: AppDecorations.glassCard,
          child: Row(children: [
            Container(width: 40, height: 40,
              decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
              child: Icon(AppColors.isMinimalTheme ? Icons.dark_mode_outlined : Icons.light_mode_outlined, color: AppColors.primary, size: 20)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Εμφάνιση', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
              Text(AppColors.isMinimalTheme ? 'Minimal Λευκό (Ενεργό)' : 'Σκοτεινό (Ενεργό)', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
            ])),
            Switch(
              value: AppColors.isMinimalTheme,
              onChanged: (val) async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('is_minimal_theme', val);
                if (val) {
                  AppColors.setMinimalTheme();
                } else {
                  AppColors.setDarkTheme();
                }
                themeNotifier.value = val;
              },
              activeColor: AppColors.primary,
            ),
          ]),
        ),
      ),

      // Other items
      _buildSettingRow(Icons.notifications_outlined, 'Ειδοποιήσεις', AppColors.accent),
      _buildSettingRow(Icons.shield_outlined, 'Απόρρητο', AppColors.teal),
      _buildSettingRow(Icons.school_outlined, 'Coaching', AppColors.warmOrange),
      _buildSettingRow(Icons.help_outline, 'Βοήθεια', AppColors.info),
    ]);
  }

  Widget _buildSettingRow(IconData icon, String label, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: AppDecorations.glassCard,
      child: Row(children: [
        Container(width: 40, height: 40,
          decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 20)),
        const SizedBox(width: 14),
        Expanded(child: Text(label, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textSecondary))),
        const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 20),
      ]),
    );
  }
}
