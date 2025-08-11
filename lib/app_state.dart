import 'package:boneka/authentication/login/login_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _isPersonalAccount =
          prefs.getBool('ff_isPersonalAccount') ?? _isPersonalAccount;
      _currentUserRole =
          prefs.getString('ff_currentUserRole') ?? _currentUserRole;
      final userJson = prefs.getString('ff_currentUser');
      if (userJson != null) {
        _currentUser = UserModel.fromJson(jsonDecode(userJson));
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  // User Data Management
  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;
  set currentUser(UserModel? value) {
    _currentUser = value;
    if (value != null) {
      prefs.setString('ff_currentUser', jsonEncode(value.toJson()));
      _currentUserRole = value.role; // Update role when user is set
      prefs.setString('ff_currentUserRole', value.role);
    } else {
      prefs.remove('ff_currentUser');
      _currentUserRole = '';
      prefs.remove('ff_currentUserRole');
    }
    notifyListeners();
  }

  // Helper method to update user
  void updateUser(UserModel Function(UserModel) updateFn) {
    if (_currentUser != null) {
      _currentUser = updateFn(_currentUser!);
      prefs.setString('ff_currentUser', jsonEncode(_currentUser!.toJson()));
      notifyListeners();
    }
  }

  String _currentUserRole = '';
  String get currentUserRole => _currentUserRole;
  set currentUserRole(String value) {
    _currentUserRole = value;
    prefs.setString('ff_currentUserRole', value);
    notifyListeners();
  }

  bool _isPersonalAccount = true;
  bool get isPersonalAccount => _isPersonalAccount;
  set isPersonalAccount(bool value) {
    _isPersonalAccount = value;
    prefs.setBool('ff_isPersonalAccount', value);
    notifyListeners();
  }

  bool _requestsFound = false;
  bool get requestsFound => _requestsFound;
  set requestsFound(bool value) {
    _requestsFound = value;
    notifyListeners();
  }

  // Helper method to safely initialize persisted state
  void _safeInit(Function() initializeField) {
    try {
      initializeField();
    } catch (_) {}
  }

  // Clear all user data on logout
  Future<void> logout() async {
    _currentUser = null;
    _currentUserRole = '';
    _isPersonalAccount = false;
    _requestsFound = false;

    await prefs.remove('ff_currentUser');
    await prefs.remove('ff_currentUserRole');
    await prefs.remove('ff_isPersonalAccount');

    notifyListeners();
  }
}
