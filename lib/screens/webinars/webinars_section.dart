import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_decorations.dart';

class WebinarsCalendarSection extends StatefulWidget {
  const WebinarsCalendarSection({super.key});

  @override
  State<WebinarsCalendarSection> createState() => _WebinarsCalendarSectionState();
}

class _WebinarsCalendarSectionState extends State<WebinarsCalendarSection> {
  final List<Map<String, dynamic>> _webinars = [
    {
      'title': 'Πώς να χτίσεις υγιεινές συνήθειες',
      'speaker': 'Μαρία Κ. — Διατροφολόγος',
      'emoji': '🥗',
      'date': DateTime.now().add(const Duration(days: 2, hours: 10)),
      'duration': '45 λεπτά',
      'attendees': 34,
      'maxAttendees': 50,
      'registered': false,
      'color': const Color(0xFF22C55E),
    },
    {
      'title': 'Social Media & Αυτοεκτίμηση',
      'speaker': 'Ελένη Δ. — Ψυχολόγος Εφήβων',
      'emoji': '📱',
      'date': DateTime.now().add(const Duration(days: 5, hours: 14)),
      'duration': '60 λεπτά',
      'attendees': 42,
      'maxAttendees': 50,
      'registered': false,
      'color': const Color(0xFF8B5CF6),
    },
    {
      'title': 'Mindful Eating: Φάε με επίγνωση',
      'speaker': 'Νίκος Π. — Life Coach',
      'emoji': '🧘',
      'date': DateTime.now().add(const Duration(days: 8, hours: 11)),
      'duration': '45 λεπτά',
      'attendees': 18,
      'maxAttendees': 50,
      'registered': false,
      'color': const Color(0xFF06B6D4),
    },
    {
      'title': 'Ύπνος & Ενέργεια: Ο πλήρης οδηγός',
      'speaker': 'Δρ. Σοφία Μ. — Παιδίατρος',
      'emoji': '😴',
      'date': DateTime.now().add(const Duration(days: 12, hours: 17)),
      'duration': '50 λεπτά',
      'attendees': 27,
      'maxAttendees': 50,
      'registered': false,
      'color': const Color(0xFFF97316),
    },
  ];

  void _toggleRegistration(int index) {
    setState(() {
      final w = _webinars[index];
      final wasRegistered = w['registered'] as bool;
      w['registered'] = !wasRegistered;
      w['attendees'] = (w['attendees'] as int) + (wasRegistered ? -1 : 1);
    });

    if (_webinars[index]['registered'] as bool) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(children: [
            const Text('✅ ', style: TextStyle(fontSize: 16)),
            Expanded(child: Text('Εγγραφή στο "${_webinars[index]['title']}"', style: GoogleFonts.inter(fontSize: 13))),
          ]),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Webinars 📅', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: AppColors.success.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
              child: Text('ΔΩΡΕΑΝ', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.success)),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text('Live sessions από ειδικούς — ανοιχτά για όλους', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
        const SizedBox(height: 16),

        // Mini calendar strip for context
        _buildCalendarStrip(),
        const SizedBox(height: 16),

        // Webinar cards
        ...List.generate(_webinars.length, (i) => _buildWebinarCard(i)),
      ],
    );
  }

  Widget _buildCalendarStrip() {
    final now = DateTime.now();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppDecorations.glassCard,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(7, (i) {
          final day = now.add(Duration(days: i));
          final hasWebinar = _webinars.any((w) {
            final d = w['date'] as DateTime;
            return d.day == day.day && d.month == day.month;
          });
          final isToday = i == 0;
          return Column(
            children: [
              Text(
                DateFormat('E').format(day).substring(0, 2),
                style: GoogleFonts.inter(fontSize: 11, color: isToday ? AppColors.primary : AppColors.textMuted),
              ),
              const SizedBox(height: 6),
              Container(
                width: 34, height: 34,
                decoration: BoxDecoration(
                  gradient: isToday ? AppColors.primaryGradient : null,
                  color: isToday ? null : (hasWebinar ? AppColors.success.withOpacity(0.15) : Colors.transparent),
                  borderRadius: BorderRadius.circular(10),
                  border: hasWebinar && !isToday ? Border.all(color: AppColors.success.withOpacity(0.3)) : null,
                ),
                child: Center(
                  child: Text(
                    '${day.day}',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: isToday || hasWebinar ? FontWeight.w600 : FontWeight.w400,
                      color: isToday ? Colors.white : (hasWebinar ? AppColors.success : AppColors.textSecondary),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 5, height: 5,
                decoration: BoxDecoration(
                  color: hasWebinar ? AppColors.success : Colors.transparent,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildWebinarCard(int index) {
    final w = _webinars[index];
    final color = w['color'] as Color;
    final date = w['date'] as DateTime;
    final registered = w['registered'] as bool;
    final attendees = w['attendees'] as int;
    final maxAttendees = w['maxAttendees'] as int;
    final spotsLeft = maxAttendees - attendees;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard.withOpacity(0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: registered ? AppColors.success.withOpacity(0.3) : color.withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row
          Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
              child: Center(child: Text(w['emoji'] as String, style: const TextStyle(fontSize: 22))),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(w['title'] as String, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 2),
              Text(w['speaker'] as String, style: GoogleFonts.inter(fontSize: 12, color: color, fontWeight: FontWeight.w500)),
            ])),
          ]),
          const SizedBox(height: 14),

          // Info row
          Row(children: [
            _buildInfoChip(Icons.calendar_today, DateFormat('d MMM').format(date)),
            const SizedBox(width: 8),
            _buildInfoChip(Icons.access_time, DateFormat('HH:mm').format(date)),
            const SizedBox(width: 8),
            _buildInfoChip(Icons.timer_outlined, w['duration'] as String),
          ]),
          const SizedBox(height: 12),

          // Bottom row
          Row(children: [
            // Attendees & spots
            Expanded(child: Row(children: [
              ...List.generate(3.clamp(0, attendees), (i) => Container(
                width: 22, height: 22,
                margin: EdgeInsets.only(left: i == 0 ? 0 : 0, right: 0),
                transform: Matrix4.translationValues(i * -6.0, 0, 0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [color.withOpacity(0.3), color.withOpacity(0.15)]),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surface, width: 2),
                ),
                child: Center(child: Text('👤', style: TextStyle(fontSize: 10))),
              )),
              Transform.translate(
                offset: Offset(-12, 0),
                child: Text(
                  '$attendees/$maxAttendees • $spotsLeft θέσεις',
                  style: GoogleFonts.inter(fontSize: 12, color: spotsLeft < 10 ? AppColors.warmOrange : AppColors.textMuted, fontWeight: spotsLeft < 10 ? FontWeight.w600 : FontWeight.w400),
                ),
              ),
            ])),

            // Register button
            GestureDetector(
              onTap: () => _toggleRegistration(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  gradient: registered ? null : LinearGradient(colors: [color, color.withOpacity(0.7)]),
                  color: registered ? AppColors.success.withOpacity(0.15) : null,
                  borderRadius: BorderRadius.circular(12),
                  border: registered ? Border.all(color: AppColors.success.withOpacity(0.3)) : null,
                  boxShadow: !registered ? [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8)] : [],
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  if (registered) const Icon(Icons.check_circle, size: 16, color: AppColors.success)
                  else const Icon(Icons.add, size: 16, color: Colors.white),
                  const SizedBox(width: 4),
                  Text(
                    registered ? 'Εγγραφή ✓' : 'Εγγραφή',
                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: registered ? AppColors.success : Colors.white),
                  ),
                ]),
              ),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(10)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 13, color: AppColors.textMuted),
        const SizedBox(width: 4),
        Text(text, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
      ]),
    );
  }
}
