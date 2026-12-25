import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/emergency_contact.dart';
import '../models/family_plan.dart';
import '../models/kit_item.dart';

class StorageService {
  static const _keyThemeMode = 'dsg_theme_mode';
  static const _keyKitItems = 'dsg_kit_items';
  static const _keyBookmarks = 'dsg_bookmarked_guides';
  static const _keyGuideProgress = 'dsg_guide_progress';
  static const _keyContacts = 'dsg_personal_contacts';
  static const _keyFamilyPlan = 'dsg_family_plan';
  static const _keyBestQuizScore = 'dsg_best_quiz_score';
  static const _keyUserProfile = 'dsg_user_profile';
  static const _keyIsLoggedIn = 'dsg_is_logged_in';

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

  Future<List<KitItem>?> loadKitItems() async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(_keyKitItems);
    if (raw == null || raw.isEmpty) return null;
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => KitItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveKitItems(List<KitItem> items) async {
    final prefs = await _getPrefs();
    final raw = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_keyKitItems, raw);
  }

  Future<Set<String>> loadBookmarks() async {
    final prefs = await _getPrefs();
    return (prefs.getStringList(_keyBookmarks) ?? const []).toSet();
  }

  Future<void> saveBookmarks(Set<String> bookmarks) async {
    final prefs = await _getPrefs();
    await prefs.setStringList(_keyBookmarks, bookmarks.toList());
  }

  Future<Set<String>> loadCompletedGuideSteps() async {
    final prefs = await _getPrefs();
    return (prefs.getStringList(_keyGuideProgress) ?? const []).toSet();
  }

  Future<void> saveCompletedGuideSteps(Set<String> steps) async {
    final prefs = await _getPrefs();
    await prefs.setStringList(_keyGuideProgress, steps.toList());
  }

  Future<List<EmergencyContact>> loadPersonalContacts() async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(_keyContacts);
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => EmergencyContact.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> savePersonalContacts(List<EmergencyContact> contacts) async {
    final prefs = await _getPrefs();
    final raw = jsonEncode(contacts.map((e) => e.toJson()).toList());
    await prefs.setString(_keyContacts, raw);
  }

  Future<FamilyPlan> loadFamilyPlan() async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(_keyFamilyPlan);
    if (raw == null || raw.isEmpty) return const FamilyPlan();
    return FamilyPlan.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveFamilyPlan(FamilyPlan plan) async {
    final prefs = await _getPrefs();
    await prefs.setString(_keyFamilyPlan, jsonEncode(plan.toJson()));
  }

  Future<int> loadBestQuizScore() async {
    final prefs = await _getPrefs();
    return prefs.getInt(_keyBestQuizScore) ?? 0;
  }

  Future<void> saveBestQuizScore(int score) async {
    final prefs = await _getPrefs();
    await prefs.setInt(_keyBestQuizScore, score);
  }

  Future<Map<String, String>?> loadUserProfile() async {
    final prefs = await _getPrefs();
    final raw = prefs.getString(_keyUserProfile);
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((k, v) => MapEntry(k, v.toString()));
  }

  Future<void> saveUserProfile(Map<String, String> profile) async {
    final prefs = await _getPrefs();
    await prefs.setString(_keyUserProfile, jsonEncode(profile));
  }

  Future<bool> loadIsLoggedIn() async {
    final prefs = await _getPrefs();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  Future<void> saveIsLoggedIn(bool value) async {
    final prefs = await _getPrefs();
    await prefs.setBool(_keyIsLoggedIn, value);
  }

  Future<void> clearAll() async {
    final prefs = await _getPrefs();
    await prefs.clear();
  }
}
