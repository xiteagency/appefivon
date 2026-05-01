import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_decorations.dart';

class GoalsTab extends StatefulWidget {
  const GoalsTab({super.key});

  @override
  State<GoalsTab> createState() => _GoalsTabState();
}

class _GoalsTabState extends State<GoalsTab> {
  final List<Map<String, dynamic>> _activeGoals = [
    {'emoji': '💧', 'title': 'Πίνω 6 ποτήρια νερό', 'category': 'Υγεία', 'progress': 0.7, 'streak': 5, 'color': const Color(0xFF06B6D4), 'isToday': true},
    {'emoji': '🍎', 'title': 'Τρώω φρούτο κάθε μέρα', 'category': 'Διατροφή', 'progress': 0.4, 'streak': 3, 'color': const Color(0xFF22C55E), 'isToday': false},
    {'emoji': '📵', 'title': '30 λεπτά χωρίς κινητό', 'category': 'Digital Wellbeing', 'progress': 0.85, 'streak': 6, 'color': const Color(0xFF8B5CF6), 'isToday': true},
    {'emoji': '🚶', 'title': '20 λεπτά περπάτημα', 'category': 'Κίνηση', 'progress': 0.55, 'streak': 4, 'color': const Color(0xFFF97316), 'isToday': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Οι στόχοι μου', style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                GestureDetector(
                  onTap: _showAddGoalSheet,
                  child: Container(width: 44, height: 44, decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(14)),
                    child: const Icon(Icons.add, color: Colors.white)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Μικρά βήματα, μεγάλα αποτελέσματα 🌱', style: GoogleFonts.inter(fontSize: 14, color: AppColors.textMuted)),
            const SizedBox(height: 24),
            _buildWeeklyOverview(),
            const SizedBox(height: 24),
            Text('Ενεργοί στόχοι', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 14),
            ..._activeGoals.map((g) => _buildGoalCard(g)),
            const SizedBox(height: 24),
            _buildSuggestedSection(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklyOverview() {
    final days = ['Δε', 'Τρ', 'Τε', 'Πε', 'Πα', 'Σα', 'Κυ'];
    final today = DateTime.now().weekday - 1;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppDecorations.glassMorphism,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Αυτή η εβδομάδα', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: AppColors.success.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
              child: Text('75%', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.success))),
          ]),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (i) {
              final isToday = i == today;
              final done = i < today;
              return Column(children: [
                Text(days[i], style: GoogleFonts.inter(fontSize: 12, color: isToday ? AppColors.primary : AppColors.textMuted, fontWeight: isToday ? FontWeight.w600 : FontWeight.w400)),
                const SizedBox(height: 8),
                Container(width: 36, height: 36,
                  decoration: BoxDecoration(gradient: isToday ? AppColors.primaryGradient : null, color: done ? AppColors.success.withOpacity(0.15) : (!isToday ? AppColors.surfaceLight : null), borderRadius: BorderRadius.circular(10)),
                  child: Center(child: done ? const Icon(Icons.check, size: 16, color: AppColors.success) : isToday ? const Text('💪', style: TextStyle(fontSize: 16)) : null)),
              ]);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard(Map<String, dynamic> goal) {
    final color = goal['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: AppColors.surfaceCard.withOpacity(0.6), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.15))),
      child: Column(children: [
        Row(children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
            child: Center(child: Text(goal['emoji'] as String, style: const TextStyle(fontSize: 24)))),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(goal['title'] as String, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            const SizedBox(height: 4),
            Row(children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                child: Text(goal['category'] as String, style: GoogleFonts.inter(fontSize: 11, color: color, fontWeight: FontWeight.w500))),
              const SizedBox(width: 8),
              Text('🔥 ${goal['streak']} μέρες', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
            ]),
          ])),
          goal['isToday'] == true
            ? GestureDetector(
                onTap: () => setState(() { goal['isToday'] = false; goal['progress'] = ((goal['progress'] as double) + 0.15).clamp(0.0, 1.0); goal['streak'] = (goal['streak'] as int) + 1; }),
                child: Container(width: 40, height: 40, decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.check, color: Colors.white, size: 20)))
            : Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.success.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.check_circle, color: AppColors.success, size: 22)),
        ]),
        const SizedBox(height: 14),
        LinearPercentIndicator(lineHeight: 8, percent: goal['progress'] as double, backgroundColor: AppColors.surfaceLight, progressColor: color, barRadius: const Radius.circular(10), padding: EdgeInsets.zero, animation: true, animationDuration: 800),
      ]),
    );
  }

  Widget _buildSuggestedSection() {
    final suggestions = [
      {'emoji': '🧘', 'title': '5 λεπτά αναπνοής', 'cat': 'Mindfulness'},
      {'emoji': '😴', 'title': 'Κοιμάμαι πριν τις 11', 'cat': 'Ύπνος'},
      {'emoji': '📖', 'title': '15 λεπτά διάβασμα', 'cat': 'Μάθηση'},
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Προτεινόμενοι στόχοι ✨', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
      const SizedBox(height: 14),
      ...suggestions.map((s) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.surfaceLight.withOpacity(0.5), borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          Text(s['emoji']!, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(s['title']!, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
            Text(s['cat']!, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
          ])),
          Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
            child: Text('+ Πρόσθεσε', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary))),
        ]),
      )),
    ]);
  }

  void _showAddGoalSheet() {
    showModalBottomSheet(context: context, backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.textMuted, borderRadius: BorderRadius.circular(10))),
        const SizedBox(height: 24),
        Text('Νέος στόχος 🎯', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 20),
        TextField(style: GoogleFonts.inter(color: AppColors.textPrimary), decoration: const InputDecoration(hintText: 'π.χ. 20 λεπτά γυμναστική')),
        const SizedBox(height: 16),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Navigator.pop(ctx), child: const Text('Δημιουργία'))),
        const SizedBox(height: 16),
      ])),
    );
  }
}
