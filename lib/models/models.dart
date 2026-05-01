import 'package:uuid/uuid.dart';

class UserProfile {
  final String id;
  String nickname;
  int age;
  String? avatarEmoji;
  List<String> interests;
  Map<String, dynamic> onboardingAnswers;
  DateTime createdAt;

  UserProfile({
    String? id,
    this.nickname = '',
    this.age = 14,
    this.avatarEmoji,
    this.interests = const [],
    this.onboardingAnswers = const {},
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();
}

class DailyCheckIn {
  final String id;
  final DateTime date;
  final int moodRating; // 1-5
  final String? moodEmoji;
  final int energyLevel; // 1-5
  final int sleepQuality; // 1-5
  final List<String> feelings;
  final String? journalEntry;
  final bool ateSomethingGood;
  final bool movedBody;
  final bool drankWater;
  final bool tookBreak;

  DailyCheckIn({
    String? id,
    DateTime? date,
    this.moodRating = 3,
    this.moodEmoji,
    this.energyLevel = 3,
    this.sleepQuality = 3,
    this.feelings = const [],
    this.journalEntry,
    this.ateSomethingGood = false,
    this.movedBody = false,
    this.drankWater = false,
    this.tookBreak = false,
  })  : id = id ?? const Uuid().v4(),
        date = date ?? DateTime.now();
}

class Goal {
  final String id;
  String title;
  String description;
  String category; // nutrition, exercise, mental, social
  String emoji;
  bool isCompleted;
  DateTime createdAt;
  DateTime? completedAt;
  int streak;
  int targetDays;

  Goal({
    String? id,
    required this.title,
    this.description = '',
    this.category = 'general',
    this.emoji = '🎯',
    this.isCompleted = false,
    DateTime? createdAt,
    this.completedAt,
    this.streak = 0,
    this.targetDays = 7,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();
}

class ChatMessage {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final String? senderName;

  ChatMessage({
    String? id,
    required this.content,
    required this.isUser,
    DateTime? timestamp,
    this.senderName,
  })  : id = id ?? const Uuid().v4(),
        timestamp = timestamp ?? DateTime.now();
}

class CommunityPost {
  final String id;
  final String authorName;
  final String authorEmoji;
  final String content;
  final DateTime timestamp;
  int likes;
  int comments;
  final String category;
  bool isLiked;

  CommunityPost({
    String? id,
    required this.authorName,
    required this.authorEmoji,
    required this.content,
    DateTime? timestamp,
    this.likes = 0,
    this.comments = 0,
    this.category = 'general',
    this.isLiked = false,
  })  : id = id ?? const Uuid().v4(),
        timestamp = timestamp ?? DateTime.now();
}
