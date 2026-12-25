import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/emergency_contact.dart';
import '../models/family_plan.dart';
import '../models/kit_item.dart';

/// Local persistent database storing user accounts and per-user isolated
/// records (checklist progress, quiz results, learning progress, contacts,
/// and family plans) across Android and Web.
class StorageService {
  static const _keyThemeMode = 'dsg_theme_mode';
  static const _keyUsersTable = 'dsg_db_users';
  static const _keyActiveUser = 'dsg_db_active_user';

  SharedPreferences? _prefs;

  Future<SharedPreferences> _getPrefs() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  String _scopeKey(String base, String userKey) => '${base}_$userKey';

  Future<String?> loadThemeMode() async {
    final prefs = await _getPrefs();
    return prefs.getString(_keyThemeMode);
  }

  Future<void> saveThemeMode(String mode) async {
    final prefs = await _getPrefs();
    await prefs.setString(_keyThemeMode, mode);
  }

  // --- User Accounts Table ---

  Future<Map<String, Map<String, String>>> loadUsers() async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(_keyUsersTable);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (email, data) => MapEntry(
        email,
        (data as Map<String, dynamic>).map(
          (k, v) => MapEntry(k, v.toString()),
        ),
      ),
    );
  }

  Future<void> saveUsers(Map<String, Map<String, String>> users) async {
    final prefs = await _getPrefs();
    await prefs.setString(_keyUsersTable, jsonEncode(users));
  }

  Future<String?> loadActiveUserEmail() async {
    final prefs = await _getPrefs();
    return prefs.getString(_keyActiveUser);
  }

  Future<void> saveActiveUserEmail(String? email) async {
    final prefs = await _getPrefs();
    if (email == null) {
      await prefs.remove(_keyActiveUser);
    } else {
      await prefs.setString(_keyActiveUser, email);
    }
  }

  // --- Per-User Isolated Records ---

  Future<List<KitItem>?> loadKitItems(String userKey) async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(_scopeKey('dsg_db_kit', userKey));
    if (raw == null || raw.isEmpty) return null;
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => KitItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveKitItems(String userKey, List<KitItem> items) async {
    final prefs = await _getPrefs();
    final raw = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_scopeKey('dsg_db_kit', userKey), raw);
  }

  Future<Set<String>> loadBookmarks(String userKey) async {
    final prefs = await _getPrefs();
    return (prefs.getStringList(_scopeKey('dsg_db_bookmarks', userKey)) ??
            const [])
        .toSet();
  }

  Future<void> saveBookmarks(String userKey, Set<String> bookmarks) async {
    final prefs = await _getPrefs();
    await prefs.setStringList(
      _scopeKey('dsg_db_bookmarks', userKey),
      bookmarks.toList(),
    );
  }

  Future<Set<String>> loadCompletedGuideSteps(String userKey) async {
    final prefs = await _getPrefs();
    return (prefs.getStringList(_scopeKey('dsg_db_learning', userKey)) ??
            const [])
        .toSet();
  }

  Future<void> saveCompletedGuideSteps(
    String userKey,
    Set<String> steps,
  ) async {
    final prefs = await _getPrefs();
    await prefs.setStringList(
      _scopeKey('dsg_db_learning', userKey),
      steps.toList(),
    );
  }

  Future<List<EmergencyContact>> loadPersonalContacts(String userKey) async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(_scopeKey('dsg_db_contacts', userKey));
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => EmergencyContact.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> savePersonalContacts(
    String userKey,
    List<EmergencyContact> contacts,
  ) async {
    final prefs = await _getPrefs();
    final raw = jsonEncode(contacts.map((e) => e.toJson()).toList());
    await prefs.setString(_scopeKey('dsg_db_contacts', userKey), raw);
  }

  Future<FamilyPlan> loadFamilyPlan(String userKey) async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(_scopeKey('dsg_db_plan', userKey));
    if (raw == null || raw.isEmpty) return const FamilyPlan();
    return FamilyPlan.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveFamilyPlan(String userKey, FamilyPlan plan) async {
    final prefs = await _getPrefs();
    await prefs.setString(
      _scopeKey('dsg_db_plan', userKey),
      jsonEncode(plan.toJson()),
    );
  }

  Future<int> loadBestQuizScore(String userKey) async {
    final prefs = await _getPrefs();
    return prefs.getInt(_scopeKey('dsg_db_quiz_best', userKey)) ?? 0;
  }

  Future<void> saveBestQuizScore(String userKey, int score) async {
    final prefs = await _getPrefs();
    await prefs.setInt(_scopeKey('dsg_db_quiz_best', userKey), score);
  }

  Future<void> clearAll() async {
    final prefs = await _getPrefs();
    await prefs.clear();
  }
}
