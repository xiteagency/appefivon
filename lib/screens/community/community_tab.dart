import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_decorations.dart';

class CommunityTab extends StatefulWidget {
  const CommunityTab({super.key});
  @override
  State<CommunityTab> createState() => _CommunityTabState();
}

class _CommunityTabState extends State<CommunityTab> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _chatFocus = FocusNode();

  final List<Map<String, dynamic>> _posts = [
    {'author': 'Μαρία', 'emoji': '🌸', 'content': 'Σήμερα κατάφερα να πιω 8 ποτήρια νερό! 💧 Ποιος άλλος προσπαθεί;', 'likes': 24, 'comments': 8, 'category': 'Υγεία', 'time': '2 ώρες', 'isLiked': false},
    {'author': 'Νίκος', 'emoji': '🔥', 'content': 'Μετά από 1 μήνα χωρίς junk food νιώθω απίστευτα! Δεν ήταν εύκολο αλλά άξιζε 💪', 'likes': 42, 'comments': 15, 'category': 'Διατροφή', 'time': '4 ώρες', 'isLiked': true},
    {'author': 'Ελένη', 'emoji': '🦋', 'content': 'Σταμάτησα να συγκρίνω τον εαυτό μου με τα social media. Η πραγματική ζωή είναι πιο ωραία ❤️', 'likes': 67, 'comments': 22, 'category': 'Self-Love', 'time': '6 ώρες', 'isLiked': false},
    {'author': 'Γιώργος', 'emoji': '⚡', 'content': 'Ξεκίνησα yoga πριν 2 εβδομάδες. Κοιμάμαι πολύ καλύτερα τώρα! 🧘', 'likes': 31, 'comments': 11, 'category': 'Mindfulness', 'time': '1 μέρα', 'isLiked': false},
    {'author': 'Σοφία', 'emoji': '🌟', 'content': 'Tip: Αντί για δίαιτα, προσπαθήστε να προσθέσετε πράγματα στη διατροφή σας αντί να αφαιρέσετε. Περισσότερα φρούτα, νερό, λαχανικά! 🥗', 'likes': 89, 'comments': 34, 'category': 'Διατροφή', 'time': '1 μέρα', 'isLiked': true},
  ];

  final List<Map<String, dynamic>> _chatMessages = [
    {'author': 'Κώστας', 'emoji': '💫', 'content': 'Καλημέρα! Πώς ξεκίνησε η μέρα σας;', 'time': '09:15', 'isMe': false},
    {'author': 'Αλίκη', 'emoji': '🌺', 'content': 'Καλημέρα! Έκανα πρωινό γυμναστική σήμερα 💪', 'time': '09:20', 'isMe': false},
    {'author': 'Δημήτρης', 'emoji': '🎵', 'content': 'Εγώ ξεκίνησα με smoothie μπανάνα-φράουλα! Ποιος θέλει συνταγή;', 'time': '09:25', 'isMe': false},
    {'author': 'Εύα', 'emoji': '🌈', 'content': 'Ναι! Στείλε παρακαλώ! 🙌', 'time': '09:28', 'isMe': false},
  ];

  bool _isTyping = false;

  final _botResponses = [
    {'author': 'Αλίκη', 'emoji': '🌺', 'responses': ['Τέλεια! Συνέχισε έτσι! 💜', 'Κι εγώ το ίδιο σκέφτομαι! 😊', 'Ωραία ιδέα, θα το δοκιμάσω κι εγώ!']},
    {'author': 'Κώστας', 'emoji': '💫', 'responses': ['Πολύ ωραίο αυτό! 🙌', 'Μπράβο σου! Σε εμπνέεις! 🔥', 'Χαίρομαι που το μοιράζεσαι!']},
    {'author': 'Δημήτρης', 'emoji': '🎵', 'responses': ['Αυτό θέλω κι εγώ να ξεκινήσω! 💪', 'Πώς τα καταφέρνεις; Tips;', 'Ωραίο vibe! ✨']},
    {'author': 'Εύα', 'emoji': '🌈', 'responses': ['Ναιιι! 100% συμφωνώ! 😍', 'Μαζί τα καταφέρνουμε! 🤝', 'Αυτό ακριβώς χρειαζόμουν να ακούσω! 🌟']},
    {'author': 'Σοφία', 'emoji': '🌟', 'responses': ['Σωστά! Μικρά βήματα κάθε μέρα 🌱', 'Εγώ ξεκίνησα χθες, νιώθω ήδη καλύτερα!', 'Σ\'ευχαριστώ που το μοιράστηκες! ❤️']},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _chatController.dispose();
    _scrollController.dispose();
    _chatFocus.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _chatController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _chatMessages.add({
        'author': 'Εγώ',
        'emoji': '😊',
        'content': text,
        'time': DateFormat('HH:mm').format(DateTime.now()),
        'isMe': true,
      });
      _chatController.clear();
    });
    _scrollToBottom();
    _simulateResponse();
  }

  void _simulateResponse() {
    setState(() => _isTyping = true);
    final rng = Random();
    final bot = _botResponses[rng.nextInt(_botResponses.length)];
    final responses = bot['responses'] as List<String>;
    final delay = 1200 + rng.nextInt(2000);
    Timer(Duration(milliseconds: delay), () {
      if (!mounted) return;
      setState(() {
        _isTyping = false;
        _chatMessages.add({
          'author': bot['author'],
          'emoji': bot['emoji'],
          'content': responses[rng.nextInt(responses.length)],
          'time': DateFormat('HH:mm').format(DateTime.now()),
          'isMe': false,
        });
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 80,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
      child: SafeArea(
        child: Column(children: [
          Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Κοινότητα', style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 4),
            Text('Μοιράσου, μάθε, εξελίξου μαζί 💜', style: GoogleFonts.inter(fontSize: 14, color: AppColors.textMuted)),
          ])),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(14)),
            child: TabBar(controller: _tabController,
              indicator: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)),
              indicatorSize: TabBarIndicatorSize.tab, dividerColor: Colors.transparent,
              labelColor: Colors.white, unselectedLabelColor: AppColors.textMuted,
              labelStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
              tabs: const [Tab(text: '📝 Αναρτήσεις'), Tab(text: '💬 Chat')],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(child: TabBarView(controller: _tabController, children: [_buildPostsFeed(), _buildChatView()])),
        ]),
      ),
    );
  }

  Widget _buildPostsFeed() {
    return Stack(children: [
      ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
        itemCount: _posts.length,
        itemBuilder: (ctx, i) => _buildPostCard(_posts[i]),
      ),
      Positioned(right: 20, bottom: 20, child: GestureDetector(
        onTap: () {},
        child: Container(width: 56, height: 56,
          decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 16, offset: const Offset(0, 4))]),
          child: const Icon(Icons.edit_rounded, color: Colors.white)),
      )),
    ]);
  }

  Widget _buildPostCard(Map<String, dynamic> post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14), padding: const EdgeInsets.all(18),
      decoration: AppDecorations.glassCard,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 40, height: 40, decoration: BoxDecoration(gradient: AppColors.coolGradient, borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text(post['emoji'] as String, style: const TextStyle(fontSize: 20)))),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(post['author'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            Text('${post['time']} πριν', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
          ])),
          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Text(post['category'] as String, style: GoogleFonts.inter(fontSize: 11, color: AppColors.primaryLight, fontWeight: FontWeight.w500))),
        ]),
        const SizedBox(height: 14),
        Text(post['content'] as String, style: GoogleFonts.inter(fontSize: 15, color: AppColors.textSecondary, height: 1.5)),
        const SizedBox(height: 14),
        Row(children: [
          GestureDetector(
            onTap: () => setState(() { post['isLiked'] = !(post['isLiked'] as bool); post['likes'] = (post['likes'] as int) + (post['isLiked'] as bool ? 1 : -1); }),
            child: Row(children: [
              Icon(post['isLiked'] as bool ? Icons.favorite : Icons.favorite_border, size: 20, color: post['isLiked'] as bool ? AppColors.accent : AppColors.textMuted),
              const SizedBox(width: 4),
              Text('${post['likes']}', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
            ]),
          ),
          const SizedBox(width: 20),
          Row(children: [
            const Icon(Icons.chat_bubble_outline, size: 18, color: AppColors.textMuted),
            const SizedBox(width: 4),
            Text('${post['comments']}', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
          ]),
          const Spacer(),
          const Icon(Icons.share_outlined, size: 18, color: AppColors.textMuted),
        ]),
      ]),
    );
  }

  Widget _buildChatView() {
    return Column(children: [
      // Online users bar
      Container(
        height: 46,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(color: AppColors.surfaceCard.withOpacity(0.5), borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text('12 online', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.success)),
          const SizedBox(width: 14),
          Expanded(child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(
            children: ['💫', '🌺', '🎵', '🌈', '🌟', '⚡', '🦋', '🔥'].map((e) => Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Container(width: 28, height: 28,
                decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(8)),
                child: Center(child: Text(e, style: const TextStyle(fontSize: 14)))),
            )).toList(),
          ))),
        ]),
      ),
      const SizedBox(height: 10),

      // Messages
      Expanded(
        child: ListView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: _chatMessages.length + (_isTyping ? 1 : 0),
          itemBuilder: (ctx, i) {
            if (i == _chatMessages.length && _isTyping) return _buildTypingIndicator();
            final msg = _chatMessages[i];
            final isMe = msg['isMe'] as bool;
            return _buildChatBubble(msg, isMe);
          },
        ),
      ),

      // Input
      Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        decoration: BoxDecoration(color: AppColors.surface, border: Border(top: BorderSide(color: AppColors.primaryLight.withOpacity(0.1)))),
        child: SafeArea(
          top: false,
          child: Row(children: [
            Expanded(child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(24)),
              child: TextField(
                controller: _chatController,
                focusNode: _chatFocus,
                style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 14),
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
                decoration: InputDecoration(
                  hintText: 'Γράψε μήνυμα...',
                  hintStyle: GoogleFonts.inter(color: AppColors.textMuted),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            )),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: _sendMessage,
              child: Container(width: 44, height: 44,
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8)]),
                child: const Icon(Icons.send_rounded, color: Colors.white, size: 20)),
            ),
          ]),
        ),
      ),
    ]);
  }

  Widget _buildChatBubble(Map<String, dynamic> msg, bool isMe) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMe) ...[
            Container(width: 34, height: 34,
              decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(10)),
              child: Center(child: Text(msg['emoji'] as String, style: const TextStyle(fontSize: 16)))),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(msg['author'] as String, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: isMe ? AppColors.primaryLight : AppColors.textPrimary)),
                  const SizedBox(width: 6),
                  Text(msg['time'] as String, style: GoogleFonts.inter(fontSize: 10, color: AppColors.textMuted)),
                ]),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: isMe ? AppColors.primaryGradient : null,
                    color: isMe ? null : AppColors.surfaceLight,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(isMe ? 16 : 4),
                      topRight: Radius.circular(isMe ? 4 : 16),
                      bottomLeft: const Radius.circular(16),
                      bottomRight: const Radius.circular(16),
                    ),
                    boxShadow: isMe ? [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 8)] : [],
                  ),
                  child: Text(msg['content'] as String, style: GoogleFonts.inter(fontSize: 14, color: isMe ? Colors.white : AppColors.textSecondary)),
                ),
              ],
            ),
          ),
          if (isMe) const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Container(width: 34, height: 34,
          decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(10)),
          child: const Center(child: Text('💬', style: TextStyle(fontSize: 16)))),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(16)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            _buildDot(0), const SizedBox(width: 4),
            _buildDot(200), const SizedBox(width: 4),
            _buildDot(400),
          ]),
        ),
      ]),
    );
  }

  Widget _buildDot(int delayMs) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.3, end: 1.0),
      duration: const Duration(milliseconds: 600),
      builder: (ctx, val, child) => Container(
        width: 7, height: 7,
        decoration: BoxDecoration(color: AppColors.textMuted.withOpacity(val), shape: BoxShape.circle),
      ),
    );
  }
}
