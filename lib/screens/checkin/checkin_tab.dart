import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_decorations.dart';

class CheckInTab extends StatefulWidget {
  const CheckInTab({super.key});

  @override
  State<CheckInTab> createState() => _CheckInTabState();
}

class _CheckInTabState extends State<CheckInTab>
    with SingleTickerProviderStateMixin {
  int _currentStep = 0;
  int _moodRating = 0;
  int _energyLevel = 0;
  int _sleepQuality = 0;
  final Set<String> _selectedFeelings = {};
  final TextEditingController _journalController = TextEditingController();
  final Map<String, bool> _habits = {
    'water': false,
    'fruit': false,
    'move': false,
    'relax': false,
    'sleep': false,
    'social': false,
  };

  bool _isCompleted = false;

  late AnimationController _confettiController;
  late Animation<double> _confettiAnimation;

  final List<Map<String, dynamic>> _moodEmojis = [
    {'emoji': '😢', 'label': 'Πολύ\nάσχημα', 'color': Color(0xFFEF4444)},
    {'emoji': '😕', 'label': 'Μέτρια', 'color': Color(0xFFF97316)},
    {'emoji': '😐', 'label': 'Οκ', 'color': Color(0xFFEAB308)},
    {'emoji': '😊', 'label': 'Καλά', 'color': Color(0xFF22C55E)},
    {'emoji': '🤩', 'label': 'Τέλεια!', 'color': Color(0xFF8B5CF6)},
  ];

  final List<Map<String, String>> _feelingOptions = [
    {'emoji': '😌', 'label': 'Ήρεμος/η'},
    {'emoji': '😰', 'label': 'Αγχωμένος/η'},
    {'emoji': '😊', 'label': 'Χαρούμενος/η'},
    {'emoji': '😔', 'label': 'Λυπημένος/η'},
    {'emoji': '💪', 'label': 'Δυνατός/ή'},
    {'emoji': '😴', 'label': 'Κουρασμένος/η'},
    {'emoji': '🤗', 'label': 'Ευγνώμων'},
    {'emoji': '😤', 'label': 'Θυμωμένος/η'},
    {'emoji': '🥰', 'label': 'Αγαπημένος/η'},
    {'emoji': '🤔', 'label': 'Μπερδεμένος/η'},
    {'emoji': '🌟', 'label': 'Αισιόδοξος/η'},
    {'emoji': '😶', 'label': 'Αδιάφορος/η'},
  ];

  @override
  void initState() {
    super.initState();
    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _confettiAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _confettiController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _journalController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: SafeArea(
        child: _isCompleted ? _buildCompletedView() : _buildCheckInFlow(),
      ),
    );
  }

  Widget _buildCheckInFlow() {
    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Text(
                'Daily Check-in',
                style: GoogleFonts.outfit(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_currentStep + 1}/4',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Progress bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (_currentStep + 1) / 4,
              backgroundColor: AppColors.surfaceLight,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 6,
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Steps
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _buildCurrentStep(),
          ),
        ),

        // Bottom button
        Padding(
          padding: const EdgeInsets.all(20),
          child: _buildNextButton(),
        ),
      ],
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildMoodStep();
      case 1:
        return _buildFeelingsStep();
      case 2:
        return _buildHabitsStep();
      case 3:
        return _buildJournalStep();
      default:
        return const SizedBox();
    }
  }

  Widget _buildMoodStep() {
    return SingleChildScrollView(
      key: const ValueKey('mood'),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Πώς νιώθεις σήμερα;',
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Επίλεξε αυτό που σε εκφράζει',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(5, (index) {
              final mood = _moodEmojis[index];
              final isSelected = _moodRating == index + 1;
              return GestureDetector(
                onTap: () => setState(() => _moodRating = index + 1),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (mood['color'] as Color).withOpacity(0.15)
                        : AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(20),
                    border: isSelected
                        ? Border.all(
                            color: mood['color'] as Color,
                            width: 2,
                          )
                        : null,
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color:
                                  (mood['color'] as Color).withOpacity(0.3),
                              blurRadius: 12,
                            ),
                          ]
                        : [],
                  ),
                  child: Column(
                    children: [
                      Text(
                        mood['emoji'] as String,
                        style: TextStyle(
                          fontSize: isSelected ? 42 : 34,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        mood['label'] as String,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: isSelected
                              ? mood['color'] as Color
                              : AppColors.textMuted,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 40),

          // Energy level
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppDecorations.glassCard,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '⚡ Ενέργεια',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(5, (index) {
                    final isSelected = _energyLevel >= index + 1;
                    return GestureDetector(
                      onTap: () =>
                          setState(() => _energyLevel = index + 1),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.warmOrange.withOpacity(0.2)
                              : AppColors.surfaceLight,
                          borderRadius: BorderRadius.circular(12),
                          border: isSelected
                              ? Border.all(
                                  color: AppColors.warmOrange
                                      .withOpacity(0.5))
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            '⚡',
                            style: TextStyle(
                              fontSize: isSelected ? 22 : 16,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Sleep quality
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppDecorations.glassCard,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '😴 Ύπνος',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(5, (index) {
                    final isSelected = _sleepQuality >= index + 1;
                    return GestureDetector(
                      onTap: () =>
                          setState(() => _sleepQuality = index + 1),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.info.withOpacity(0.2)
                              : AppColors.surfaceLight,
                          borderRadius: BorderRadius.circular(12),
                          border: isSelected
                              ? Border.all(
                                  color:
                                      AppColors.info.withOpacity(0.5))
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            '⭐',
                            style: TextStyle(
                              fontSize: isSelected ? 22 : 16,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeelingsStep() {
    return SingleChildScrollView(
      key: const ValueKey('feelings'),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Τι νιώθεις αυτή τη στιγμή;',
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Μπορείς να επιλέξεις πολλαπλά',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _feelingOptions.map((feeling) {
              final isSelected =
                  _selectedFeelings.contains(feeling['label']);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selectedFeelings.remove(feeling['label']);
                    } else {
                      _selectedFeelings.add(feeling['label']!);
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient:
                        isSelected ? AppColors.primaryGradient : null,
                    color: isSelected ? null : AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 8,
                            ),
                          ]
                        : [],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        feeling['emoji']!,
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        feeling['label']!,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHabitsStep() {
    final habitItems = [
      {'key': 'water', 'emoji': '💧', 'label': 'Ήπια αρκετό νερό'},
      {'key': 'fruit', 'emoji': '🍎', 'label': 'Έφαγα φρούτα/λαχανικά'},
      {'key': 'move', 'emoji': '🏃', 'label': 'Κινήθηκα/γυμνάστηκα'},
      {'key': 'relax', 'emoji': '🧘', 'label': 'Πήρα χρόνο για μένα'},
      {'key': 'sleep', 'emoji': '😴', 'label': 'Κοιμήθηκα αρκετά'},
      {'key': 'social', 'emoji': '👥', 'label': 'Μίλησα με κάποιον'},
    ];

    return SingleChildScrollView(
      key: const ValueKey('habits'),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Οι συνήθειές σου σήμερα',
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Τσέκαρε ό,τι έκανες σήμερα',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 24),
          ...habitItems.map((item) {
            final isChecked = _habits[item['key']] ?? false;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _habits[item['key'] as String] = !isChecked;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: isChecked
                      ? AppColors.success.withOpacity(0.1)
                      : AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(18),
                  border: isChecked
                      ? Border.all(
                          color: AppColors.success.withOpacity(0.3),
                        )
                      : null,
                ),
                child: Row(
                  children: [
                    Text(
                      item['emoji'] as String,
                      style: const TextStyle(fontSize: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        item['label'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: isChecked
                              ? AppColors.textPrimary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: isChecked
                            ? AppColors.success
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isChecked
                              ? AppColors.success
                              : AppColors.textMuted,
                          width: 2,
                        ),
                      ),
                      child: isChecked
                          ? const Icon(
                              Icons.check,
                              size: 18,
                              color: Colors.white,
                            )
                          : null,
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildJournalStep() {
    return SingleChildScrollView(
      key: const ValueKey('journal'),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Θέλεις να γράψεις κάτι;',
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Αυτό είναι ο δικός σου χώρος. Γράψε ελεύθερα.',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            decoration: AppDecorations.glassCard,
            padding: const EdgeInsets.all(4),
            child: TextField(
              controller: _journalController,
              maxLines: 8,
              style: GoogleFonts.inter(
                fontSize: 15,
                color: AppColors.textPrimary,
                height: 1.6,
              ),
              decoration: InputDecoration(
                hintText:
                    'Σήμερα νιώθω...\nΈμαθα κάτι νέο...\nΕυγνωμονώ για...',
                hintStyle: GoogleFonts.inter(
                  color: AppColors.textMuted.withOpacity(0.5),
                  fontSize: 15,
                  height: 1.6,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.info.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.info.withOpacity(0.2),
              ),
            ),
            child: Row(
              children: [
                const Text('🔒', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Ό,τι γράψεις παραμένει ιδιωτικό και μόνο δικό σου.',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppColors.info,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    final isLastStep = _currentStep == 3;
    return GestureDetector(
      onTap: () {
        if (isLastStep) {
          _confettiController.forward();
          setState(() => _isCompleted = true);
        } else {
          setState(() => _currentStep++);
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: Text(
            isLastStep ? 'Ολοκλήρωση ✨' : 'Συνέχεια →',
            style: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCompletedView() {
    return ScaleTransition(
      scale: _confettiAnimation,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 80)),
              const SizedBox(height: 24),
              Text(
                'Μπράβο!',
                style: GoogleFonts.outfit(
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Ολοκλήρωσες το check-in σου!\nΚάθε μέρα που κάνεις check-in,\nκαταλαβαίνεις τον εαυτό σου λίγο καλύτερα.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF6B35), Color(0xFFFF2E63)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🔥', style: TextStyle(fontSize: 28)),
                    const SizedBox(width: 12),
                    Text(
                      '4 μέρες σερί!',
                      style: GoogleFonts.outfit(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isCompleted = false;
                    _currentStep = 0;
                    _moodRating = 0;
                    _energyLevel = 0;
                    _sleepQuality = 0;
                    _selectedFeelings.clear();
                    _journalController.clear();
                    _habits.updateAll((key, value) => false);
                    _confettiController.reset();
                  });
                },
                child: Text(
                  'Κλείσιμο',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: AppColors.textMuted,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
