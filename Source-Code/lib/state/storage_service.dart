import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/emergency_contact.dart';
import '../models/family_plan.dart';
import '../models/kit_item.dart';

class UserRecordData {
  const UserRecordData({
    this.kitItems,
    this.bookmarkedGuides = const {'earthquake', 'flood'},
    this.completedGuideSteps = const {},
    this.personalContacts = const [],
    this.familyPlan = const FamilyPlan(),
    this.bestQuizScore = 0,
    this.quizHistory = const [],
  });

  final List<KitItem>? kitItems;
  final Set<String> bookmarkedGuides;
  final Set<String> completedGuideSteps;
  final List<EmergencyContact> personalContacts;
  final FamilyPlan familyPlan;
  final int bestQuizScore;
  final List<Map<String, dynamic>> quizHistory;

  Map<String, dynamic> toJson() => {
    'kitItems': kitItems?.map((e) => e.toJson()).toList(),
    'bookmarkedGuides': bookmarkedGuides.toList(),
    'completedGuideSteps': completedGuideSteps.toList(),
    'personalContacts': personalContacts.map((e) => e.toJson()).toList(),
    'familyPlan': familyPlan.toJson(),
    'bestQuizScore': bestQuizScore,
    'quizHistory': quizHistory,
  };

  factory UserRecordData.fromJson(Map<String, dynamic> json) {
    final rawKit = json['kitItems'] as List<dynamic>?;
    final rawBookmarks = json['bookmarkedGuides'] as List<dynamic>?;
    final rawSteps = json['completedGuideSteps'] as List<dynamic>?;
    final rawContacts = json['personalContacts'] as List<dynamic>?;
    final rawPlan = json['familyPlan'] as Map<String, dynamic>?;
    final rawHistory = json['quizHistory'] as List<dynamic>?;

    return UserRecordData(
      kitItems: rawKit
          ?.map((e) => KitItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      bookmarkedGuides: rawBookmarks != null
          ? rawBookmarks.map((e) => e.toString()).toSet()
          : const {'earthquake', 'flood'},
      completedGuideSteps: rawSteps != null
          ? rawSteps.map((e) => e.toString()).toSet()
          : const {},
      personalContacts: rawContacts != null
          ? rawContacts
                .map((e) => EmergencyContact.fromJson(e as Map<String, dynamic>))
                .toList()
          : const [],
      familyPlan: rawPlan != null
          ? FamilyPlan.fromJson(rawPlan)
          : const FamilyPlan(),
      bestQuizScore: json['bestQuizScore'] as int? ?? 0,
      quizHistory: rawHistory != null
          ? rawHistory.map((e) => Map<String, dynamic>.from(e as Map)).toList()
          : const [],
    );
  }
}

class StorageService {
  static const _keyThemeMode = 'dsg_theme_mode';
  static const _keyUsersTable = 'dsg_db_users';
  static const _keyActiveUserId = 'dsg_db_active_user_id';
  static const _recordPrefix = 'dsg_db_records_';

  SharedPreferences? _prefs;

  Future<SharedPreferences> _getPrefs() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<String?> loadThemeMode() async {
    final prefs = await _getPrefs();
    return prefs.getString(_keyThemeMode);
  }

  Future<void> saveThemeMode(String mode) async {
    final prefs = await _getPrefs();
    await prefs.setString(_keyThemeMode, mode);
  }

  /// Loads all registered user accounts keyed by normalized email.
  Future<Map<String, Map<String, String>>> loadUsersTable() async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(_keyUsersTable);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (userId, data) => MapEntry(
        userId,
        Map<String, String>.from(data as Map<String, dynamic>),
      ),
    );
  }

  Future<void> saveUsersTable(Map<String, Map<String, String>> users) async {
    final prefs = await _getPrefs();
    await prefs.setString(_keyUsersTable, jsonEncode(users));
  }

  Future<String?> loadActiveUserId() async {
    final prefs = await _getPrefs();
    return prefs.getString(_keyActiveUserId);
  }

  Future<void> saveActiveUserId(String? userId) async {
    final prefs = await _getPrefs();
    if (userId == null) {
      await prefs.remove(_keyActiveUserId);
    } else {
      await prefs.setString(_keyActiveUserId, userId);
    }
  }

  /// Loads an isolated per-user record (checklist, quiz results, learning progress).
  Future<UserRecordData> loadUserRecord(String userId) async {
    final prefs = await _getPrefs();
    final raw = prefs.getString('$_recordPrefix$userId');
    if (raw == null || raw.isEmpty) return const UserRecordData();
    return UserRecordData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  /// Saves an isolated per-user record.
  Future<void> saveUserRecord(String userId, UserRecordData record) async {
    final prefs = await _getPrefs();
    await prefs.setString('$_recordPrefix$userId', jsonEncode(record.toJson()));
  }

  Future<void> clearAll() async {
    final prefs = await _getPrefs();
    await prefs.clear();
  }
}
