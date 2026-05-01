import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_decorations.dart';
import '../booking/booking_sheet.dart';
import '../subscription/subscription_screen.dart';
import '../webinars/webinars_section.dart';

class DashboardTab extends StatefulWidget {
  const DashboardTab({super.key});

  @override
  State<DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<DashboardTab> {
  String _nickname = 'φίλε';
  String _emoji = '😊';
  int _streak = 3;
  double _dailyProgress = 0.45;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nickname = prefs.getString('nickname') ?? 'φίλε';
      _emoji = prefs.getString('avatar_emoji') ?? '😊';
    });
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Καλημέρα';
    if (hour < 17) return 'Καλό μεσημέρι';
    if (hour < 21) return 'Καλό απόγευμα';
    return 'Καλό βράδυ';
  }

  String _getMotivationalQuote() {
    final quotes = [
      'Η αλλαγή ξεκινάει με ένα μικρό βήμα. 🌱',
      'Είσαι αρκετός/ή ακριβώς όπως είσαι. 💜',
      'Κάθε μέρα είναι μια νέα ευκαιρία. ✨',
      'Ο δρόμος είναι πιο σημαντικός από τον προορισμό. 🛤️',
      'Φρόντισε τον εαυτό σου — το αξίζεις. 🌸',
      'Δεν χρειάζεται να είσαι τέλειος/α. 🦋',
      'Μικρές αλλαγές, μεγάλα αποτελέσματα. 🔥',
    ];
    return quotes[DateTime.now().day % quotes.length];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: SafeArea(
        child: AnimationLimiter(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 375),
              childAnimationBuilder: (widget) => SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(child: widget),
              ),
              children: [
                // Greeting header
                _buildHeader(),
                const SizedBox(height: 24),

                // Motivational quote
                _buildQuoteCard(),
                const SizedBox(height: 20),

                // Daily progress
                _buildDailyProgressCard(),
                const SizedBox(height: 20),

                // Streak card
                _buildStreakCard(),
                const SizedBox(height: 24),

                // Premium guides section
                _buildPremiumGuidesSection(),
                const SizedBox(height: 24),

                // Coaching section with subscription
                _buildCoachingSection(),
                const SizedBox(height: 24),

                // Webinars calendar
                const WebinarsCalendarSection(),
                const SizedBox(height: 24),

                // Quick actions
                _buildQuickActions(),
                const SizedBox(height: 20),

                // Today's tips
                _buildTipsSection(),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(_emoji, style: const TextStyle(fontSize: 28)),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_getGreeting()},',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textMuted,
                ),
              ),
              Text(
                _nickname,
                style: GoogleFonts.outfit(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Stack(
            children: [
              const Center(
                child: Icon(
                  Icons.notifications_outlined,
                  color: AppColors.textSecondary,
                  size: 22,
                ),
              ),
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuoteCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.15),
            AppColors.accent.withOpacity(0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          const Text('💭', style: TextStyle(fontSize: 32)),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              _getMotivationalQuote(),
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyProgressCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppDecorations.glassMorphism,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Η μέρα σου',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${(_dailyProgress * 100).toInt()}%',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.success,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          LinearPercentIndicator(
            lineHeight: 12,
            percent: _dailyProgress,
            backgroundColor: AppColors.surfaceLight,
            linearGradient: AppColors.primaryGradient,
            barRadius: const Radius.circular(10),
            padding: EdgeInsets.zero,
            animation: true,
            animationDuration: 1000,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildProgressItem('💧', 'Νερό', true),
              _buildProgressItem('🍎', 'Φρούτο', false),
              _buildProgressItem('🚶', 'Κίνηση', true),
              _buildProgressItem('😌', 'Ηρεμία', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressItem(String emoji, String label, bool done) {
    return Column(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: done
                ? AppColors.success.withOpacity(0.15)
                : AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(16),
            border: done
                ? Border.all(color: AppColors.success.withOpacity(0.3))
                : null,
          ),
          child: Stack(
            children: [
              Center(
                child: Text(
                  emoji,
                  style: TextStyle(
                    fontSize: 24,
                    color: done ? null : Colors.grey,
                  ),
                ),
              ),
              if (done)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 10,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: done ? AppColors.textSecondary : AppColors.textMuted,
            fontWeight: done ? FontWeight.w500 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildStreakCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6B35), Color(0xFFFF2E63)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B35).withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const Text('🔥', style: TextStyle(fontSize: 40)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$_streak μέρες σερί!',
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Συνέχισε! Κάνε check-in για να κρατήσεις το streak σου.',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Γρήγορες ενέργειες',
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                '📝',
                'Check-in',
                'Πώς είσαι σήμερα;',
                const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(
                '💬',
                'Chat',
                'Μίλα με κάποιον',
                const LinearGradient(
                  colors: [Color(0xFF14B8A6), Color(0xFF06B6D4)],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    String emoji,
    String title,
    String subtitle,
    LinearGradient gradient,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: gradient.colors.first.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 32)),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumGuidesSection() {
    final guides = [
      {'emoji': '🥗', 'title': 'Ισορροπημένη\nΔιατροφή', 'subtitle': '8 ενότητες', 'locked': false, 'color': const Color(0xFF22C55E)},
      {'emoji': '🧠', 'title': 'Σώμα &\nΑυτοεκτίμηση', 'subtitle': '6 ενότητες', 'locked': true, 'color': const Color(0xFF8B5CF6)},
      {'emoji': '📵', 'title': 'Digital\nDetox Guide', 'subtitle': '5 ενότητες', 'locked': true, 'color': const Color(0xFF06B6D4)},
      {'emoji': '😴', 'title': 'Ύπνος &\nΑνάρρωση', 'subtitle': '7 ενότητες', 'locked': true, 'color': const Color(0xFFF97316)},
      {'emoji': '💪', 'title': 'Κίνηση\nγια Εφήβους', 'subtitle': '10 ενότητες', 'locked': true, 'color': const Color(0xFFEF4444)},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Εξειδικευμένοι Οδηγοί 📚', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(gradient: AppColors.warmGradient, borderRadius: BorderRadius.circular(12)),
              child: Text('PRO', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text('Βήμα-βήμα οδηγοί από ειδικούς, για εσένα', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
        const SizedBox(height: 14),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: guides.length,
            itemBuilder: (context, index) {
              final guide = guides[index];
              final color = guide['color'] as Color;
              final locked = guide['locked'] as bool;
              return Container(
                width: 150,
                margin: EdgeInsets.only(right: 12, left: index == 0 ? 0 : 0),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceCard.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: color.withOpacity(0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(guide['emoji'] as String, style: const TextStyle(fontSize: 28)),
                        if (locked)
                          Container(
                            width: 28, height: 28,
                            decoration: BoxDecoration(color: AppColors.warmOrange.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                            child: const Icon(Icons.lock_rounded, size: 14, color: AppColors.warmOrange),
                          )
                        else
                          Container(
                            width: 28, height: 28,
                            decoration: BoxDecoration(color: AppColors.success.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                            child: const Icon(Icons.play_arrow_rounded, size: 16, color: AppColors.success),
                          ),
                      ],
                    ),
                    const Spacer(),
                    Text(guide['title'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.3)),
                    const SizedBox(height: 6),
                    Text(guide['subtitle'] as String, style: GoogleFonts.inter(fontSize: 11, color: color, fontWeight: FontWeight.w500)),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        // Unlock all CTA
        GestureDetector(
          onTap: () => SubscriptionScreen.show(context),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [AppColors.warmOrange.withOpacity(0.12), AppColors.accent.withOpacity(0.08)]),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.warmOrange.withOpacity(0.25)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(gradient: AppColors.warmGradient, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.star_rounded, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Ξεκλείδωσε όλους τους οδηγούς', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.warmOrange)),
                    Text('Αποκτά πρόσβαση σε 30+ εξειδικευμένες ενότητες', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                  ]),
                ),
                const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.warmOrange),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCoachingSection() {
    final coaches = [
      {'name': 'Μαρία Κ.', 'emoji': '👩‍⚕️', 'specialty': 'Διατροφολόγος', 'rating': '4.9', 'sessions': '120+', 'available': true, 'color': const Color(0xFF22C55E)},
      {'name': 'Νίκος Π.', 'emoji': '🧑‍🏫', 'specialty': 'Life Coach', 'rating': '4.8', 'sessions': '85+', 'available': true, 'color': const Color(0xFF8B5CF6)},
      {'name': 'Ελένη Δ.', 'emoji': '👩‍💼', 'specialty': 'Ψυχολόγος Εφήβων', 'rating': '5.0', 'sessions': '200+', 'available': false, 'color': const Color(0xFF06B6D4)},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Coaching 1:1 🎓', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            GestureDetector(
              onTap: () {},
              child: Text('Δες όλους →', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.primary)),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text('Προσωπική καθοδήγηση από πιστοποιημένους ειδικούς', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
        const SizedBox(height: 16),

        // Subscription banner
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF7C3AED), Color(0xFFDB2777)],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(14)),
                    child: const Center(child: Text('👑', style: TextStyle(fontSize: 26))),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('AppEfivon Pro', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                      Text('Ξεκλείδωσε coaching & premium content', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withOpacity(0.8))),
                    ]),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                      child: Column(children: [
                        Text('€4.99', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                        Text('/μήνα', style: GoogleFonts.inter(fontSize: 11, color: Colors.white.withOpacity(0.7))),
                      ]),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                      child: Column(children: [
                        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Text('€39.99', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primary)),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(6)),
                            child: Text('-33%', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                          ),
                        ]),
                        Text('/χρόνο', style: GoogleFonts.inter(fontSize: 11, color: AppColors.textMuted)),
                      ]),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () => SubscriptionScreen.show(context),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                  child: Center(child: Text('Ξεκίνα Δωρεάν Δοκιμή 7 Ημερών', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.primary))),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Coaches list
        Text('Οι coaches μας', style: GoogleFonts.outfit(fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        const SizedBox(height: 12),
        ...coaches.map((coach) {
          final color = coach['color'] as Color;
          final available = coach['available'] as bool;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceCard.withOpacity(0.6),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: color.withOpacity(0.15)),
            ),
            child: Row(
              children: [
                Container(
                  width: 56, height: 56,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [color.withOpacity(0.2), color.withOpacity(0.1)]),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(child: Text(coach['emoji'] as String, style: const TextStyle(fontSize: 28))),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Text(coach['name'] as String, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      const SizedBox(width: 8),
                      if (available)
                        Container(
                          width: 8, height: 8,
                          decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
                        ),
                    ]),
                    const SizedBox(height: 2),
                    Text(coach['specialty'] as String, style: GoogleFonts.inter(fontSize: 13, color: color, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 4),
                    Row(children: [
                      const Icon(Icons.star_rounded, size: 14, color: AppColors.warmYellow),
                      const SizedBox(width: 3),
                      Text(coach['rating'] as String, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
                      const SizedBox(width: 10),
                      Text('${coach['sessions']} sessions', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                    ]),
                  ]),
                ),
                GestureDetector(
                  onTap: available ? () => BookingSheet.show(context, coach) : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: available ? LinearGradient(colors: [color, color.withOpacity(0.7)]) : null,
                      color: available ? null : AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: available ? [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8)] : [],
                    ),
                    child: Text(
                      available ? 'Book' : 'Σύντομα',
                      style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: available ? Colors.white : AppColors.textMuted),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildTipsSection() {
    final tips = [
      {
        'emoji': '🥤',
        'title': 'Ήπιες νερό;',
        'desc': 'Θυμήσου να πίνεις τουλάχιστον 6 ποτήρια νερό τη μέρα.',
      },
      {
        'emoji': '🌅',
        'title': 'Πρωινό ρουτίνα',
        'desc': 'Ξεκίνα τη μέρα σου με ένα γεύμα που σε χαροποιεί.',
      },
      {
        'emoji': '📵',
        'title': 'Digital detox',
        'desc': '10 λεπτά χωρίς κινητό μπορούν να κάνουν θαύματα.',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tips για σένα 💡',
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),
        ...tips.map((tip) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: AppDecorations.glassCard,
              child: Row(
                children: [
                  Text(
                    tip['emoji']!,
                    style: const TextStyle(fontSize: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tip['title']!,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          tip['desc']!,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}
