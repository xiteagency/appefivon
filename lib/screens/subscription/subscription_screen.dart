import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_decorations.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  static Future<void> show(BuildContext context) {
    return Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (ctx, anim, anim2) => const SubscriptionScreen(),
        transitionsBuilder: (ctx, anim, anim2, child) {
          return SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(
              CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int _selectedPlan = 1; // 0=monthly, 1=yearly
  bool _isProcessing = false;
  bool _isDone = false;

  final _features = [
    {'emoji': '📚', 'text': 'Πρόσβαση σε 30+ εξειδικευμένους οδηγούς'},
    {'emoji': '🎓', 'text': 'Coaching 1:1 με πιστοποιημένους ειδικούς'},
    {'emoji': '📊', 'text': 'Αναλυτικά στατιστικά & αναφορές'},
    {'emoji': '🔔', 'text': 'Εξατομικευμένες υπενθυμίσεις'},
    {'emoji': '👥', 'text': 'Ιδιωτικές ομάδες community'},
    {'emoji': '🎯', 'text': 'Premium πρόγραμμα στόχων'},
    {'emoji': '💬', 'text': 'Απεριόριστο chat με coaches'},
    {'emoji': '🎥', 'text': 'Πρόσβαση σε αρχείο webinars'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: _isDone ? _buildSuccess() : _buildSubscriptionView(),
        ),
      ),
    );
  }

  Widget _buildSubscriptionView() {
    return Column(
      children: [
        // Top bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.close, size: 18, color: AppColors.textSecondary),
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(gradient: AppColors.warmGradient, borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Text('👑', style: TextStyle(fontSize: 14)),
                const SizedBox(width: 4),
                Text('PRO', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
              ]),
            ),
          ]),
        ),

        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 8),
                const Text('👑', style: TextStyle(fontSize: 60)),
                const SizedBox(height: 16),
                Text('AppEfivon Pro', style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                const SizedBox(height: 8),
                Text('Ξεκλείδωσε την πλήρη εμπειρία\nαυτογνωσίας & καθοδήγησης',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(fontSize: 15, color: AppColors.textSecondary, height: 1.5)),
                const SizedBox(height: 28),

                // Features list
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: AppDecorations.glassMorphism,
                  child: Column(
                    children: _features.map((f) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(children: [
                        Text(f['emoji']!, style: const TextStyle(fontSize: 20)),
                        const SizedBox(width: 14),
                        Expanded(child: Text(f['text']!, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary, fontWeight: FontWeight.w500))),
                        const Icon(Icons.check_circle, size: 18, color: AppColors.success),
                      ]),
                    )).toList(),
                  ),
                ),
                const SizedBox(height: 24),

                // Plan selection
                Row(children: [
                  Expanded(child: _buildPlanCard(
                    0, 'Μηνιαίο', '€4.99', '/μήνα', null,
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: _buildPlanCard(
                    1, 'Ετήσιο', '€39.99', '/χρόνο', '-33%',
                  )),
                ]),
                const SizedBox(height: 20),

                // Free trial banner
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.success.withOpacity(0.25)),
                  ),
                  child: Row(children: [
                    const Text('🎁', style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('7 ημέρες δωρεάν δοκιμή', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.success)),
                      Text('Ακύρωσε ανά πάσα στιγμή, χωρίς χρέωση', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                    ])),
                  ]),
                ),
                const SizedBox(height: 24),

                // Subscribe button
                GestureDetector(
                  onTap: _isProcessing ? null : _handleSubscribe,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 16, offset: const Offset(0, 6))],
                    ),
                    child: Center(
                      child: _isProcessing
                          ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                          : Text(
                              'Ξεκίνα Δωρεάν Δοκιμή 7 Ημερών',
                              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  _selectedPlan == 0
                      ? 'Μετά τη δοκιμαστική περίοδο: €4.99/μήνα'
                      : 'Μετά τη δοκιμαστική περίοδο: €39.99/χρόνο (€3.33/μήνα)',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted),
                ),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  GestureDetector(
                    onTap: () {},
                    child: Text('Όροι Χρήσης', style: GoogleFonts.inter(fontSize: 12, color: AppColors.primary, decoration: TextDecoration.underline)),
                  ),
                  Text(' • ', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                  GestureDetector(
                    onTap: () {},
                    child: Text('Πολιτική Απορρήτου', style: GoogleFonts.inter(fontSize: 12, color: AppColors.primary, decoration: TextDecoration.underline)),
                  ),
                ]),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPlanCard(int index, String name, String price, String period, String? badge) {
    final isSelected = _selectedPlan == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedPlan = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.primaryGradient : null,
          color: isSelected ? null : AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(18),
          border: isSelected ? null : Border.all(color: AppColors.surfaceCard),
          boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))] : [],
        ),
        child: Column(children: [
          if (badge != null)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withOpacity(0.2) : AppColors.success,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(badge, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
            )
          else
            const SizedBox(height: 24),
          Text(name, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: isSelected ? Colors.white.withOpacity(0.8) : AppColors.textMuted)),
          const SizedBox(height: 4),
          Text(price, style: GoogleFonts.outfit(fontSize: 26, fontWeight: FontWeight.w700, color: isSelected ? Colors.white : AppColors.textPrimary)),
          Text(period, style: GoogleFonts.inter(fontSize: 12, color: isSelected ? Colors.white.withOpacity(0.7) : AppColors.textMuted)),
        ]),
      ),
    );
  }

  Future<void> _handleSubscribe() async {
    setState(() => _isProcessing = true);
    // Simulate payment processing
    await Future.delayed(const Duration(milliseconds: 2000));
    setState(() { _isProcessing = false; _isDone = true; });
  }

  Widget _buildSuccess() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120, height: 120,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 30)],
              ),
              child: const Center(child: Text('👑', style: TextStyle(fontSize: 60))),
            ),
            const SizedBox(height: 32),
            Text('Καλώς ήρθες στο Pro!', style: GoogleFonts.outfit(fontSize: 30, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            Text('Η δωρεάν δοκιμή 7 ημερών ξεκίνησε.\nΑπόλαυσε την πλήρη εμπειρία!',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(fontSize: 16, color: AppColors.textSecondary, height: 1.5)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(color: AppColors.success.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
              child: Text('✅ Ενεργή συνδρομή', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.success)),
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(18)),
                child: Center(child: Text('Πάμε! 🚀', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.white))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
