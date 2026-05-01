import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_decorations.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _totalPages = 5;

  // Onboarding data
  String _nickname = '';
  int _age = 14;
  String _selectedEmoji = '😊';
  final Set<String> _selectedInterests = {};
  int _bodyRelationship = 3;
  int _socialMediaImpact = 3;
  int _nutritionKnowledge = 3;
  final Set<String> _selectedGoals = {};



  final List<Map<String, String>> _interests = [
    {'emoji': '🥗', 'label': 'Υγιεινή Διατροφή'},
    {'emoji': '🏃', 'label': 'Άσκηση'},
    {'emoji': '🧘', 'label': 'Mindfulness'},
    {'emoji': '😴', 'label': 'Καλός Ύπνος'},
    {'emoji': '📖', 'label': 'Μάθηση'},
    {'emoji': '👥', 'label': 'Κοινωνικότητα'},
    {'emoji': '💪', 'label': 'Αυτοπεποίθηση'},
    {'emoji': '📱', 'label': 'Digital Wellbeing'},
    {'emoji': '❤️', 'label': 'Self-Love'},
  ];

  final List<Map<String, String>> _goalOptions = [
    {'emoji': '🍎', 'label': 'Να τρώω πιο ισορροπημένα'},
    {'emoji': '💧', 'label': 'Να πίνω περισσότερο νερό'},
    {'emoji': '🏋️', 'label': 'Να κινούμαι περισσότερο'},
    {'emoji': '😌', 'label': 'Να νιώθω καλά με τον εαυτό μου'},
    {'emoji': '📵', 'label': 'Λιγότερα social media'},
    {'emoji': '😴', 'label': 'Καλύτερος ύπνος'},
    {'emoji': '🧠', 'label': 'Να σκέφτομαι πιο θετικά'},
    {'emoji': '👋', 'label': 'Να κάνω νέες φιλίες'},
    {'emoji': '📚', 'label': 'Να μάθω για τη διατροφή'},
    {'emoji': '🎯', 'label': 'Να βάζω στόχους και να τους πετυχαίνω'},
  ];

  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _animController.reset();
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
      _animController.forward();
    } else {
      _completeOnboarding();
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _animController.reset();
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
      _animController.forward();
    }
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_complete', true);
    await prefs.setString('nickname', _nickname);
    await prefs.setInt('age', _age);
    await prefs.setString('avatar_emoji', _selectedEmoji);

    if (mounted) {
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top bar with progress
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    if (_currentPage > 0)
                      GestureDetector(
                        onTap: _prevPage,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 16,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      )
                    else
                      const SizedBox(width: 40),
                    Expanded(
                      child: Center(
                        child: SmoothPageIndicator(
                          controller: _pageController,
                          count: _totalPages,
                          effect: ExpandingDotsEffect(
                            dotHeight: 6,
                            dotWidth: 6,
                            activeDotColor: AppColors.primary,
                            dotColor: AppColors.surfaceLight,
                            expansionFactor: 4,
                            spacing: 6,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        if (_currentPage < _totalPages - 1) {
                          _nextPage();
                        }
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            _currentPage < _totalPages - 1 ? 'Πάμε' : '',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Pages
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (page) {
                    setState(() => _currentPage = page);
                  },
                  children: [
                    _buildWelcomePage(),
                    _buildNamePage(),
                    _buildInterestsPage(),
                    _buildSelfAssessmentPage(),
                    _buildGoalsPage(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomePage() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🌱', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 32),
            Text(
              'Καλώς ήρθες!',
              style: GoogleFonts.outfit(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Αυτό είναι το δικό σου ασφαλές μέρος.\nΕδώ δεν υπάρχουν κανόνες ή πίεση.\nΜόνο εσύ, οι στόχοι σου, και μια κοινότητα\nπου σε καταλαβαίνει.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16,
                color: AppColors.textSecondary,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 48),
            _buildGradientButton('Ας ξεκινήσουμε! ✨', _nextPage),
          ],
        ),
      ),
    );
  }

  Widget _buildNamePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          const Text('👋', style: TextStyle(fontSize: 60)),
          const SizedBox(height: 24),
          Text(
            'Πώς θέλεις να σε λέμε;',
            style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Μπορείς να χρησιμοποιήσεις ψευδώνυμο',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 32),
          TextField(
            onChanged: (value) => setState(() => _nickname = value),
            style: GoogleFonts.inter(
              fontSize: 18,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Το όνομά σου...',
              hintStyle: GoogleFonts.inter(
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Πόσο χρονών είσαι;',
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(6, (index) {
              final age = 12 + index;
              final isSelected = _age == age;
              return GestureDetector(
                onTap: () => setState(() => _age = age),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: isSelected ? AppColors.primaryGradient : null,
                    color: isSelected ? null : AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : [],
                  ),
                  child: Center(
                    child: Text(
                      '$age',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 48),
          _buildGradientButton(
            'Συνέχεια →',
            _nickname.isNotEmpty ? _nextPage : null,
          ),
        ],
      ),
    );
  }

  Widget _buildInterestsPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Τι σε ενδιαφέρει;',
            style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Επίλεξε ό,τι σου ταιριάζει (τουλάχιστον 2)',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _interests.map((interest) {
              final isSelected =
                  _selectedInterests.contains(interest['label']);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selectedInterests.remove(interest['label']);
                    } else {
                      _selectedInterests.add(interest['label']!);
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
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : [],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        interest['emoji']!,
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        interest['label']!,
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
          const SizedBox(height: 32),
          _buildGradientButton(
            'Συνέχεια →',
            _selectedInterests.length >= 2 ? _nextPage : null,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSelfAssessmentPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Πες μας λίγο για σένα',
            style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Δεν υπάρχουν σωστές ή λάθος απαντήσεις',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 32),
          _buildSliderQuestion(
            'Πώς νιώθεις για το σώμα σου;',
            '😔 Δεν νιώθω\n   καλά',
            '😊 Νιώθω\n   τέλεια!',
            _bodyRelationship,
            (val) => setState(() => _bodyRelationship = val),
          ),
          const SizedBox(height: 28),
          _buildSliderQuestion(
            'Πόσο σε επηρεάζουν τα social media;',
            '🤷 Καθόλου',
            '😟 Πάρα\n   πολύ',
            _socialMediaImpact,
            (val) => setState(() => _socialMediaImpact = val),
          ),
          const SizedBox(height: 28),
          _buildSliderQuestion(
            'Πόσα ξέρεις για τη διατροφή;',
            '🤔 Σχεδόν\n   τίποτα',
            '🧠 Αρκετά!',
            _nutritionKnowledge,
            (val) => setState(() => _nutritionKnowledge = val),
          ),
          const SizedBox(height: 40),
          _buildGradientButton('Συνέχεια →', _nextPage),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildGoalsPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Text('🎯', style: TextStyle(fontSize: 50)),
          const SizedBox(height: 16),
          Text(
            'Ποιοι είναι οι στόχοι σου;',
            style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Θα σε βοηθήσουμε να τους πετύχεις!',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 24),
          ...(_goalOptions.map((goal) {
            final isSelected = _selectedGoals.contains(goal['label']);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedGoals.remove(goal['label']);
                  } else {
                    _selectedGoals.add(goal['label']!);
                  }
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.primaryGradient : null,
                  color: isSelected ? null : AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  children: [
                    Text(
                      goal['emoji']!,
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        goal['label']!,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                    if (isSelected)
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                  ],
                ),
              ),
            );
          })),
          const SizedBox(height: 24),
          _buildGradientButton(
            'Ξεκίνα το ταξίδι σου! 🚀',
            _selectedGoals.isNotEmpty ? _nextPage : null,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSliderQuestion(
    String question,
    String leftLabel,
    String rightLabel,
    int value,
    ValueChanged<int> onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppDecorations.glassCard,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.surfaceLight,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withOpacity(0.2),
              trackHeight: 6,
              thumbShape:
                  const RoundSliderThumbShape(enabledThumbRadius: 10),
            ),
            child: Slider(
              value: value.toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              onChanged: (val) => onChanged(val.toInt()),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                leftLabel,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: AppColors.textMuted,
                ),
              ),
              Text(
                rightLabel,
                textAlign: TextAlign.end,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGradientButton(String text, VoidCallback? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: onTap != null
              ? AppColors.primaryGradient
              : const LinearGradient(
                  colors: [Color(0xFF333333), Color(0xFF333333)],
                ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: onTap != null
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ]
              : [],
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: onTap != null ? Colors.white : AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}
