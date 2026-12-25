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

  static const String _guestUserId = 'guest';

  final StorageService _storage;

  bool _isLoaded = false;
  ThemeMode _themeMode = ThemeMode.system;

  // Multi-user database state
  Map<String, Map<String, String>> _usersTable = {};
  String? _activeUserId;

  // Per-user isolated records
  List<KitItem> _kitItems = createDefaultKitItems();
  Set<String> _bookmarkedGuides = {'earthquake', 'flood'};
  Set<String> _completedGuideSteps = {};
  List<EmergencyContact> _personalContacts = [];
  FamilyPlan _familyPlan = const FamilyPlan();
  int _bestQuizScore = 0;
  List<Map<String, dynamic>> _quizHistory = [];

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
  List<Map<String, dynamic>> get quizHistory => List.unmodifiable(_quizHistory);

  bool get isLoggedIn => _activeUserId != null;
  String get currentRecordKey => _activeUserId ?? _guestUserId;
  Map<String, String>? get _activeUser =>
      _activeUserId != null ? _usersTable[_activeUserId] : null;
  String? get userName => _activeUser?['name'];
  String? get userEmail => _activeUser?['email'];

  int get packedKitCount => _kitItems.where((i) => i.isChecked).length;
  double get kitProgress =>
      _kitItems.isEmpty ? 0 : packedKitCount / _kitItems.length;

  int get totalGuideSteps =>
      kDisasterGuides.fold<int>(0, (sum, g) => sum + g.totalSteps);

  int completedStepsForGuide(DisasterGuide guide) {
    final prefix = '${guide.id}:';
    return _completedGuideSteps.where((k) => k.startsWith(prefix)).length;
  }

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

    _usersTable = await _storage.loadUsersTable();
    final savedActiveId = await _storage.loadActiveUserId();
    _activeUserId =
        (savedActiveId != null && _usersTable.containsKey(savedActiveId))
            ? savedActiveId
            : null;

    await _loadRecordFor(currentRecordKey);
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> _loadRecordFor(String userId) async {
    final record = await _storage.loadUserRecord(userId);
    _kitItems = (record.kitItems != null && record.kitItems!.isNotEmpty)
        ? record.kitItems!
        : createDefaultKitItems();
    _bookmarkedGuides = record.bookmarkedGuides.isNotEmpty
        ? record.bookmarkedGuides
        : {'earthquake', 'flood'};
    _completedGuideSteps = {...record.completedGuideSteps};
    _personalContacts = [...record.personalContacts];
    _familyPlan = record.familyPlan;
    _bestQuizScore = record.bestQuizScore;
    _quizHistory = [...record.quizHistory];
  }

  Future<void> _saveCurrentRecord() async {
    await _storage.saveUserRecord(
      currentRecordKey,
      UserRecordData(
        kitItems: _kitItems,
        bookmarkedGuides: _bookmarkedGuides,
        completedGuideSteps: _completedGuideSteps,
        personalContacts: _personalContacts,
        familyPlan: _familyPlan,
        bestQuizScore: _bestQuizScore,
        quizHistory: _quizHistory,
      ),
    );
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
        .map(
          (item) =>
              item.id == id ? item.copyWith(isChecked: !item.isChecked) : item,
        )
        .toList();
    notifyListeners();
    await _saveCurrentRecord();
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
    await _saveCurrentRecord();
  }

  Future<void> removeKitItem(String id) async {
    _kitItems = _kitItems.where((i) => i.id != id).toList();
    notifyListeners();
    await _saveCurrentRecord();
  }

  Future<void> resetKitChecklist() async {
    _kitItems = createDefaultKitItems();
    notifyListeners();
    await _saveCurrentRecord();
  }

  bool isBookmarked(String guideId) => _bookmarkedGuides.contains(guideId);

  Future<void> toggleBookmark(String guideId) async {
    if (_bookmarkedGuides.contains(guideId)) {
      _bookmarkedGuides = {..._bookmarkedGuides}..remove(guideId);
    } else {
      _bookmarkedGuides = {..._bookmarkedGuides, guideId};
    }
    notifyListeners();
    await _saveCurrentRecord();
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
    await _saveCurrentRecord();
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
    await _saveCurrentRecord();
  }

  Future<void> deletePersonalContact(String id) async {
    _personalContacts = _personalContacts.where((c) => c.id != id).toList();
    notifyListeners();
    await _saveCurrentRecord();
  }

  Future<void> updateFamilyPlan(FamilyPlan plan) async {
    _familyPlan = plan;
    notifyListeners();
    await _saveCurrentRecord();
  }

  Future<void> recordQuizScore(int score) async {
    _quizHistory = [
      {
        'score': score,
        'total': 8,
        'timestamp': DateTime.now().toIso8601String(),
      },
      ..._quizHistory,
    ];
    if (score > _bestQuizScore) {
      _bestQuizScore = score;
    }
    notifyListeners();
    await _saveCurrentRecord();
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
    _usersTable = {
      ..._usersTable,
      normalizedEmail: {
        'id': normalizedEmail,
        'name': name.trim(),
        'email': normalizedEmail,
        'phone': phone.trim(),
        'passwordHash': _hashPassword(password),
      },
    };
    _activeUserId = normalizedEmail;
    await _storage.saveUsersTable(_usersTable);
    await _storage.saveActiveUserId(_activeUserId);
    await _loadRecordFor(normalizedEmail);
    notifyListeners();
  }

  Future<bool> login({required String email, required String password}) async {
    final normalizedEmail = email.trim().toLowerCase();
    final user = _usersTable[normalizedEmail];
    if (user == null) return false;
    if (user['passwordHash'] != _hashPassword(password)) return false;

    _activeUserId = normalizedEmail;
    await _storage.saveActiveUserId(_activeUserId);
    await _loadRecordFor(normalizedEmail);
    notifyListeners();
    return true;
  }

  Future<bool> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final user = _usersTable[normalizedEmail];
    if (user == null) return false;

    _usersTable = {
      ..._usersTable,
      normalizedEmail: {
        ...user,
        'passwordHash': _hashPassword(newPassword),
      },
    };
    await _storage.saveUsersTable(_usersTable);
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _activeUserId = null;
    await _storage.saveActiveUserId(null);
    await _loadRecordFor(_guestUserId);
    notifyListeners();
  }

  Future<void> resetAllData() async {
    _themeMode = ThemeMode.system;
    _usersTable = {};
    _activeUserId = null;
    _kitItems = createDefaultKitItems();
    _bookmarkedGuides = {'earthquake', 'flood'};
    _completedGuideSteps = {};
    _personalContacts = [];
    _familyPlan = const FamilyPlan();
    _bestQuizScore = 0;
    _quizHistory = [];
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
