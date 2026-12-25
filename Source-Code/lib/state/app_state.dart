import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:material_ui/material_ui.dart';
import '../data/default_contacts_data.dart';
import '../data/default_kit_data.dart';
import '../data/disasters_data.dart';
import '../models/disaster_guide.dart';
import '../models/emergency_contact.dart';
import '../models/family_plan.dart';
import '../models/kit_item.dart';
import 'storage_service.dart';

class AppState extends ChangeNotifier {
  AppState({StorageService? storage}) : _storage = storage ?? StorageService();

  final StorageService _storage;

  bool _isLoaded = false;
  ThemeMode _themeMode = ThemeMode.system;
  Map<String, Map<String, String>> _users = {};
  String? _activeUserEmail;

  List<KitItem> _kitItems = createDefaultKitItems();
  Set<String> _bookmarkedGuides = {'earthquake', 'flood'};
  Set<String> _completedGuideSteps = {};
  List<EmergencyContact> _personalContacts = [];
  FamilyPlan _familyPlan = const FamilyPlan();
  int _bestQuizScore = 0;

  bool get isLoaded => _isLoaded;
  ThemeMode get themeMode => _themeMode;
  List<KitItem> get kitItems => List.unmodifiable(_kitItems);
  Set<String> get bookmarkedGuides => Set.unmodifiable(_bookmarkedGuides);
  Set<String> get completedGuideSteps => Set.unmodifiable(_completedGuideSteps);
  List<EmergencyContact> get systemContacts => kDefaultSystemContacts;
  List<EmergencyContact> get personalContacts =>
      List.unmodifiable(_personalContacts);
  FamilyPlan get familyPlan => _familyPlan;
  int get bestQuizScore => _bestQuizScore;

  bool get isLoggedIn => _activeUserEmail != null;
  String get _userKey => _activeUserEmail ?? 'guest';
  Map<String, String>? get _activeProfile =>
      _activeUserEmail == null ? null : _users[_activeUserEmail];
  String? get userName => _activeProfile?['name'];
  String? get userEmail => _activeProfile?['email'];

  int get packedKitCount => _kitItems.where((i) => i.isChecked).length;
  double get kitProgress =>
      _kitItems.isEmpty ? 0 : packedKitCount / _kitItems.length;

  int get totalGuideSteps =>
      kDisasterGuides.fold<int>(0, (sum, g) => sum + g.totalSteps);

  int completedStepsForGuide(DisasterGuide guide) {
    final prefix = '${guide.id}:';
    return _completedGuideSteps.where((k) => k.startsWith(prefix)).length;
  }

  /// Overall readiness score (0..100):
  /// - 50% Emergency Ready Bag kit completion
  /// - 20% Family Emergency Plan fields filled
  /// - 15% Personal Emergency Contacts saved (up to 2)
  /// - 15% Safety Guide drill steps completed / quiz
  int get readinessScore {
    final kitScore = (kitProgress * 50).round();
    final planScore = ((_familyPlan.filledCount / 5) * 20).round();
    final contactScore =
        ((_personalContacts.length.clamp(0, 2) / 2) * 15).round();
    final guideRatio = totalGuideSteps == 0
        ? 0.0
        : (_completedGuideSteps.length / 12).clamp(0.0, 1.0);
    final quizBoost = (_bestQuizScore / 8).clamp(0.0, 1.0);
    final knowledgeScore = (((guideRatio + quizBoost) / 2) * 15).round();
    return (kitScore + planScore + contactScore + knowledgeScore).clamp(0, 100);
  }

  Future<void> init() async {
    final savedTheme = await _storage.loadThemeMode();
    if (savedTheme == 'light') {
      _themeMode = ThemeMode.light;
    } else if (savedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
    } else {
      _themeMode = ThemeMode.system;
    }

    _users = await _storage.loadUsers();
    final activeEmail = await _storage.loadActiveUserEmail();
    _activeUserEmail =
        (activeEmail != null && _users.containsKey(activeEmail))
            ? activeEmail
            : null;

    await _loadUserRecords();
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> _loadUserRecords() async {
    final key = _userKey;
    final savedKit = await _storage.loadKitItems(key);
    _kitItems = (savedKit != null && savedKit.isNotEmpty)
        ? savedKit
        : createDefaultKitItems();

    final savedBookmarks = await _storage.loadBookmarks(key);
    _bookmarkedGuides =
        savedBookmarks.isNotEmpty ? savedBookmarks : {'earthquake', 'flood'};

    _completedGuideSteps = await _storage.loadCompletedGuideSteps(key);
    _personalContacts = await _storage.loadPersonalContacts(key);
    _familyPlan = await _storage.loadFamilyPlan(key);
    _bestQuizScore = await _storage.loadBestQuizScore(key);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _storage.saveThemeMode(value);
  }

  Future<void> toggleKitItem(String id) async {
    _kitItems = _kitItems
        .map((item) =>
            item.id == id ? item.copyWith(isChecked: !item.isChecked) : item)
        .toList();
    notifyListeners();
    await _storage.saveKitItems(_userKey, _kitItems);
  }

  Future<void> addCustomKitItem({
    required String name,
    required String category,
    required String quantityHint,
  }) async {
    final newItem = KitItem(
      id: 'custom_${DateTime.now().microsecondsSinceEpoch}',
      name: name.trim(),
      category: category,
      quantityHint: quantityHint.trim().isEmpty ? '1x' : quantityHint.trim(),
      isEssential: false,
      isChecked: false,
      isCustom: true,
    );
    _kitItems = [newItem, ..._kitItems];
    notifyListeners();
    await _storage.saveKitItems(_userKey, _kitItems);
  }

  Future<void> removeKitItem(String id) async {
    _kitItems = _kitItems.where((i) => i.id != id).toList();
    notifyListeners();
    await _storage.saveKitItems(_userKey, _kitItems);
  }

  Future<void> resetKitChecklist() async {
    _kitItems = createDefaultKitItems();
    notifyListeners();
    await _storage.saveKitItems(_userKey, _kitItems);
  }

  bool isBookmarked(String guideId) => _bookmarkedGuides.contains(guideId);

  Future<void> toggleBookmark(String guideId) async {
    if (_bookmarkedGuides.contains(guideId)) {
      _bookmarkedGuides = {..._bookmarkedGuides}..remove(guideId);
    } else {
      _bookmarkedGuides = {..._bookmarkedGuides, guideId};
    }
    notifyListeners();
    await _storage.saveBookmarks(_userKey, _bookmarkedGuides);
  }

  bool isGuideStepDone(String stepKey) =>
      _completedGuideSteps.contains(stepKey);

  Future<void> toggleGuideStep(String stepKey) async {
    if (_completedGuideSteps.contains(stepKey)) {
      _completedGuideSteps = {..._completedGuideSteps}..remove(stepKey);
    } else {
      _completedGuideSteps = {..._completedGuideSteps, stepKey};
    }
    notifyListeners();
    await _storage.saveCompletedGuideSteps(_userKey, _completedGuideSteps);
  }

  Future<void> addPersonalContact({
    required String name,
    required String role,
    required String phone,
    String notes = '',
  }) async {
    final contact = EmergencyContact(
      id: 'cnt_${DateTime.now().microsecondsSinceEpoch}',
      name: name.trim(),
      role: role.trim().isEmpty ? 'Emergency Contact' : role.trim(),
      phone: phone.trim(),
      notes: notes.trim(),
    );
    _personalContacts = [..._personalContacts, contact];
    notifyListeners();
    await _storage.savePersonalContacts(_userKey, _personalContacts);
  }

  Future<void> deletePersonalContact(String id) async {
    _personalContacts = _personalContacts.where((c) => c.id != id).toList();
    notifyListeners();
    await _storage.savePersonalContacts(_userKey, _personalContacts);
  }

  Future<void> updateFamilyPlan(FamilyPlan plan) async {
    _familyPlan = plan;
    notifyListeners();
    await _storage.saveFamilyPlan(_userKey, _familyPlan);
  }

  Future<void> recordQuizScore(int score) async {
    if (score > _bestQuizScore) {
      _bestQuizScore = score;
      notifyListeners();
      await _storage.saveBestQuizScore(_userKey, score);
    }
  }

  String _hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  Future<void> registerUser({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    _users = {
      ..._users,
      normalizedEmail: {
        'name': name.trim(),
        'email': normalizedEmail,
        'phone': phone.trim(),
        'passwordHash': _hashPassword(password),
      },
    };
    _activeUserEmail = normalizedEmail;
    await _storage.saveUsers(_users);
    await _storage.saveActiveUserEmail(normalizedEmail);
    await _loadUserRecords();
    notifyListeners();
  }

  Future<bool> login({required String email, required String password}) async {
    final normalizedEmail = email.trim().toLowerCase();
    final profile = _users[normalizedEmail];
    if (profile == null) return false;
    if (profile['passwordHash'] == _hashPassword(password)) {
      _activeUserEmail = normalizedEmail;
      await _storage.saveActiveUserEmail(normalizedEmail);
      await _loadUserRecords();
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final profile = _users[normalizedEmail];
    if (profile == null) return false;
    _users = {
      ..._users,
      normalizedEmail: {
        ...profile,
        'passwordHash': _hashPassword(newPassword),
      },
    };
    await _storage.saveUsers(_users);
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _activeUserEmail = null;
    await _storage.saveActiveUserEmail(null);
    await _loadUserRecords();
    notifyListeners();
  }

  Future<void> resetAllData() async {
    _themeMode = ThemeMode.system;
    _users = {};
    _activeUserEmail = null;
    _kitItems = createDefaultKitItems();
    _bookmarkedGuides = {'earthquake', 'flood'};
    _completedGuideSteps = {};
    _personalContacts = [];
    _familyPlan = const FamilyPlan();
    _bestQuizScore = 0;
    notifyListeners();
    await _storage.clearAll();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState notifier,
    required super.child,
  }) : super(notifier: notifier);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in widget tree');
    return scope!.notifier!;
  }
}
