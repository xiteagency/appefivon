import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_decorations.dart';

class BookingSheet extends StatefulWidget {
  final Map<String, dynamic> coach;
  const BookingSheet({super.key, required this.coach});

  static Future<void> show(BuildContext context, Map<String, dynamic> coach) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => BookingSheet(coach: coach),
    );
  }

  @override
  State<BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<BookingSheet> {
  int _step = 0; // 0=date, 1=time, 2=confirm, 3=done
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  String? _selectedTime;
  final List<DateTime> _availableDates = [];
  bool _isLoading = false;

  final List<String> _timeSlots = [
    '10:00', '11:00', '12:00', '14:00', '15:00',
    '16:00', '17:00', '18:00',
  ];

  // Simulate some slots being taken
  final Set<String> _takenSlots = {'12:00', '16:00'};

  @override
  void initState() {
    super.initState();
    // Generate next 14 available dates (skip weekends)
    var d = DateTime.now().add(const Duration(days: 1));
    while (_availableDates.length < 14) {
      if (d.weekday != DateTime.saturday && d.weekday != DateTime.sunday) {
        _availableDates.add(d);
      }
      d = d.add(const Duration(days: 1));
    }
    _selectedDate = _availableDates.first;
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      builder: (ctx, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              // Handle bar
              Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 8),
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(color: AppColors.textMuted.withOpacity(0.3), borderRadius: BorderRadius.circular(10)),
                ),
              ),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (_step > 0 && _step < 3) {
                          setState(() => _step--);
                        } else {
                          Navigator.pop(context);
                        }
                      },
                      child: Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(10)),
                        child: Icon(_step > 0 && _step < 3 ? Icons.arrow_back_ios_new : Icons.close, size: 14, color: AppColors.textSecondary),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        _step == 3 ? 'Επιβεβαίωση' : 'Book Session',
                        style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                      ),
                    ),
                    // Step indicator
                    if (_step < 3)
                      Row(children: List.generate(3, (i) => Container(
                        width: i == _step ? 20 : 8, height: 8,
                        margin: const EdgeInsets.only(left: 4),
                        decoration: BoxDecoration(
                          color: i == _step ? AppColors.primary : AppColors.surfaceLight,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ))),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _buildStep(),
                  ),
                ),
              ),

              // Bottom button
              if (_step < 3)
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: _buildBottomButton(),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0: return _buildDateStep();
      case 1: return _buildTimeStep();
      case 2: return _buildConfirmStep();
      case 3: return _buildDoneStep();
      default: return const SizedBox();
    }
  }

  Widget _buildDateStep() {
    return Column(
      key: const ValueKey('date'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Coach info card
        _buildCoachCard(),
        const SizedBox(height: 24),
        Text('Επίλεξε ημερομηνία', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        const SizedBox(height: 14),
        // Calendar grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.4,
          ),
          itemCount: _availableDates.length,
          itemBuilder: (ctx, i) {
            final date = _availableDates[i];
            final isSelected = _selectedDate.day == date.day && _selectedDate.month == date.month;
            final dayName = DateFormat('EEE').format(date);
            return GestureDetector(
              onTap: () => setState(() => _selectedDate = date),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.primaryGradient : null,
                  color: isSelected ? null : AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8)] : [],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(dayName.length >= 3 ? dayName.substring(0, 3) : dayName, style: GoogleFonts.inter(fontSize: 11, color: isSelected ? Colors.white.withOpacity(0.8) : AppColors.textMuted)),
                    Text('${date.day}', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: isSelected ? Colors.white : AppColors.textPrimary)),
                    Text(DateFormat('MMM').format(date), style: GoogleFonts.inter(fontSize: 10, color: isSelected ? Colors.white.withOpacity(0.7) : AppColors.textMuted)),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildTimeStep() {
    return Column(
      key: const ValueKey('time'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCoachCard(),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
          child: Row(children: [
            const Icon(Icons.calendar_today, size: 18, color: AppColors.primary),
            const SizedBox(width: 10),
            Text(DateFormat('EEEE, d MMMM yyyy').format(_selectedDate),
              style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary)),
          ]),
        ),
        const SizedBox(height: 20),
        Text('Επίλεξε ώρα', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2.2,
          ),
          itemCount: _timeSlots.length,
          itemBuilder: (ctx, i) {
            final time = _timeSlots[i];
            final taken = _takenSlots.contains(time);
            final isSelected = _selectedTime == time;
            return GestureDetector(
              onTap: taken ? null : () => setState(() => _selectedTime = time),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.primaryGradient : null,
                  color: taken ? AppColors.surfaceLight.withOpacity(0.3) : (isSelected ? null : AppColors.surfaceLight),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8)] : [],
                ),
                child: Center(
                  child: Text(
                    time,
                    style: GoogleFonts.inter(
                      fontSize: 15, fontWeight: FontWeight.w600,
                      color: taken ? AppColors.textMuted.withOpacity(0.4) : (isSelected ? Colors.white : AppColors.textSecondary),
                      decoration: taken ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildConfirmStep() {
    final color = widget.coach['color'] as Color;
    return Column(
      key: const ValueKey('confirm'),
      children: [
        const SizedBox(height: 10),
        const Text('📋', style: TextStyle(fontSize: 50)),
        const SizedBox(height: 16),
        Text('Σύνοψη Κράτησης', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppDecorations.glassMorphism,
          child: Column(children: [
            _buildConfirmRow('👤 Coach', widget.coach['name'] as String),
            _divider(),
            _buildConfirmRow('🏷️ Ειδικότητα', widget.coach['specialty'] as String),
            _divider(),
            _buildConfirmRow('📅 Ημερομηνία', DateFormat('d MMMM yyyy').format(_selectedDate)),
            _divider(),
            _buildConfirmRow('🕐 Ώρα', '$_selectedTime'),
            _divider(),
            _buildConfirmRow('⏱️ Διάρκεια', '45 λεπτά'),
            _divider(),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('💰 Κόστος', style: GoogleFonts.inter(fontSize: 14, color: AppColors.textMuted)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppColors.success.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                child: Text('Στη συνδρομή', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.success)),
              ),
            ]),
          ]),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.info.withOpacity(0.1), borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.info.withOpacity(0.2))),
          child: Row(children: [
            const Text('ℹ️', style: TextStyle(fontSize: 16)),
            const SizedBox(width: 10),
            Expanded(child: Text('Μπορείς να ακυρώσεις δωρεάν μέχρι 24h πριν.', style: GoogleFonts.inter(fontSize: 13, color: AppColors.info))),
          ]),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildDoneStep() {
    return Column(
      key: const ValueKey('done'),
      children: [
        const SizedBox(height: 40),
        Container(
          width: 100, height: 100,
          decoration: BoxDecoration(
            color: AppColors.success.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: const Center(child: Text('✅', style: TextStyle(fontSize: 50))),
        ),
        const SizedBox(height: 24),
        Text('Η κράτηση ολοκληρώθηκε!', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 12),
        Text(
          'Η συνεδρία σου με ${widget.coach['name']} είναι\nπρογραμματισμένη για ${DateFormat('d/M').format(_selectedDate)} στις $_selectedTime.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(fontSize: 15, color: AppColors.textSecondary, height: 1.5),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: AppDecorations.glassCard,
          child: Column(children: [
            _buildConfirmRow('📅', '${DateFormat('EEEE d MMMM').format(_selectedDate)}, $_selectedTime'),
            const SizedBox(height: 8),
            _buildConfirmRow('👤', '${widget.coach['name']} — ${widget.coach['specialty']}'),
          ]),
        ),
        const SizedBox(height: 24),
        Row(children: [
          Expanded(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(14)),
                child: Center(child: Text('Κλείσιμο', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textSecondary))),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(14)),
                child: Center(child: Text('📅 Ημερολόγιο', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white))),
              ),
            ),
          ),
        ]),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildCoachCard() {
    final color = widget.coach['color'] as Color;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surfaceCard.withOpacity(0.6), borderRadius: BorderRadius.circular(18), border: Border.all(color: color.withOpacity(0.15))),
      child: Row(children: [
        Container(
          width: 50, height: 50,
          decoration: BoxDecoration(gradient: LinearGradient(colors: [color.withOpacity(0.2), color.withOpacity(0.1)]), borderRadius: BorderRadius.circular(14)),
          child: Center(child: Text(widget.coach['emoji'] as String, style: const TextStyle(fontSize: 26))),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.coach['name'] as String, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
          Text(widget.coach['specialty'] as String, style: GoogleFonts.inter(fontSize: 13, color: color, fontWeight: FontWeight.w500)),
        ])),
        Row(children: [
          const Icon(Icons.star_rounded, size: 16, color: AppColors.warmYellow),
          const SizedBox(width: 3),
          Text(widget.coach['rating'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
        ]),
      ]),
    );
  }

  Widget _buildConfirmRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textMuted)),
        Flexible(child: Text(value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary), textAlign: TextAlign.end)),
      ]),
    );
  }

  Widget _divider() => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Divider(color: AppColors.surfaceLight, height: 1),
  );

  Widget _buildBottomButton() {
    final canProceed = _step == 0 || (_step == 1 && _selectedTime != null) || _step == 2;
    final labels = ['Επιλογή ώρας →', 'Επιβεβαίωση →', 'Κλείσε Ραντεβού ✅'];
    return GestureDetector(
      onTap: canProceed ? () async {
        if (_step == 2) {
          setState(() => _isLoading = true);
          await Future.delayed(const Duration(milliseconds: 1200));
          setState(() { _isLoading = false; _step = 3; });
        } else {
          setState(() => _step++);
        }
      } : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: canProceed ? AppColors.primaryGradient : null,
          color: canProceed ? null : AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(16),
          boxShadow: canProceed ? [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))] : [],
        ),
        child: Center(
          child: _isLoading
              ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
              : Text(labels[_step], style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: canProceed ? Colors.white : AppColors.textMuted)),
        ),
      ),
    );
  }
}
