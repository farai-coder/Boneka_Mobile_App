import 'package:boneka/authentication/login/login_model.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();
  factory FFAppState() => _instance;
  FFAppState._internal();

  static void reset() => _instance = FFAppState._internal();

  late Box authBox;
  late Box userBox;
  late Box idUser;

  // ------------------ USER DATA ------------------
  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;
  set currentUser(UserModel? value) {
    _currentUser = value;
    if (value != null) {
      userBox.put('currentUser', value);
      _currentUserRole = value.role;
      authBox.put('currentUserRole', value.role);
    } else {
      userBox.delete('currentUser');
      authBox.delete('currentUserRole');
    }
    notifyListeners();
  }

  // A new method to save the user model to Hive.
  Future<void> saveUserToHive(UserModel user) async {
    try {
      await userBox.put('currentUser', user);
      print('User saved to Hive successfully!');
    } catch (e) {
      print('Failed to save user to Hive: $e');
    }
  }

  // A new method to retrieve the user from Hive.
  Future<UserModel?> getUserFromHive() async {
    try {
      final user1 = userBox.get('currentUser') as UserModel?;
      print('Retrieved user from Hive: ${user1?.userId}');
      print('Retrieved user from Hive: ${user1?.email}');
      return user1;
    } catch (e) {
      print('Error getting user from Hive: $e');
      return null;
    }
  }

  void updateUser(UserModel Function(UserModel) updateFn) {
    if (_currentUser != null) {
      _currentUser = updateFn(_currentUser!);
      userBox.put('currentUser', _currentUser!);
      notifyListeners();
    }
  }

  // ------------------ TOKEN ------------------
  Future<void> setToken(String token) async {
    await authBox.put('auth_token', token);
  }

  Future<String?> getToken() async {
    return authBox.get('auth_token');
  }

  Future<void> clearToken() async {
    await authBox.delete('auth_token');
  }

  Future<String?> getUserId() async {
    try {
      final user = userBox.get('currentUser') as UserModel?;
      print('Retrieved user from Hive: ${user?.userId}');
      return user?.userId;
    } catch (e) {
      print('Error getting user ID from Hive: $e');
      return null;
    }
  }

  // ------------------ ROLE ------------------
  String _currentUserRole = '';
  String get currentUserRole => _currentUserRole;
  set currentUserRole(String value) {
    _currentUserRole = value;
    authBox.put('currentUserRole', value);
    notifyListeners();
  }

  // ------------------ FLAGS ------------------
  bool _isPersonalAccount = true;
  bool get isPersonalAccount => _isPersonalAccount;
  set isPersonalAccount(bool value) {
    _isPersonalAccount = value;
    authBox.put('isPersonalAccount', value);
    notifyListeners();
  }

  bool _requestsFound = false;
  bool get requestsFound => _requestsFound;
  set requestsFound(bool value) {
    _requestsFound = value;
    notifyListeners();
  }

  String _currentPagePath = '/';
  String get currentPagePath => _currentPagePath;
  set currentPagePath(String value) {
    _currentPagePath = value;
    authBox.put('currentPagePath', value);
    notifyListeners();
  }

  String _customerPagePath = '/';
  String _supplierPagePath = '/businessHome';

  String get customerPagePath => _customerPagePath;
  set customerPagePath(String value) {
    if (_customerPagePath != value) {
      _customerPagePath = value;
      authBox.put('customerPagePath', value);
      notifyListeners();
    }
  }

  String get supplierPagePath => _supplierPagePath;
  set supplierPagePath(String value) {
    if (_supplierPagePath != value) {
      _supplierPagePath = value;
      authBox.put('supplierPagePath', value);
      notifyListeners();
    }
  }

  // ------------------ INIT ------------------
  Future initializePersistedState() async {
    authBox = await Hive.openBox('auth_box');
    userBox = await Hive.openBox('user_box');

    _safeInit(() {
      _isPersonalAccount =
          authBox.get('isPersonalAccount') ?? _isPersonalAccount;
      _currentUserRole = authBox.get('currentUserRole') ?? _currentUserRole;
      _currentPagePath = authBox.get('currentPagePath') ?? _currentPagePath;
      _currentUser = userBox.get('currentUser');
      _customerPagePath = authBox.get('customerPagePath') ?? _customerPagePath;
      _supplierPagePath = authBox.get('supplierPagePath') ?? _supplierPagePath;
      print(userBox.get('currentUser').toString());

      final userMode = userBox.get('currentUser') as UserModel?;
      print(
          '================================================================Debugging=======================================================================================');
      if (userMode != null) {
        final userId = userMode.userId;
        print('User ID in hive: $userId');
      } else {
        print('User not found in Hive.');
      }
    });

    notifyListeners(); // notify after loading persisted state
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  void _safeInit(Function() initializeField) {
    try {
      initializeField();
    } catch (_) {}
  }

  // ------------------ DEBUG ------------------
  void debugPrintState() {
    print('=== FFAppState Debug ===');
    print('Current User: ${_currentUser?.toString() ?? 'null'}');
    print('User Role: $_currentUserRole');
    print('Token: ${authBox.get('auth_token')}');
    print('User Box Contents:');
    userBox.toMap().forEach((key, value) {
      print('   Key: $key, Value: ${value.toString()}');
    });
    print('Auth Box Contents:');
    authBox.toMap().forEach((key, value) {
      print('   Key: $key, Value: $value');
    });
    print('========================');
  }

  // ------------------ LOGOUT ------------------
  Future<void> logout() async {
    // Clear in-memory state
    _currentUser = null;
    _currentUserRole = '';
    _isPersonalAccount = true;
    _requestsFound = false;
    _currentPagePath = '/';
    _customerPagePath = '/';
    _supplierPagePath = '/businessHome';

    // Clear persisted state from Hive
    await authBox.clear();
    await userBox.clear();

    // Explicitly clear token
    await authBox.delete('auth_token');

    // Close boxes
    await authBox.close();
    await userBox.close();

    // Reopen boxes
    authBox = await Hive.openBox('auth_box');
    userBox = await Hive.openBox('user_box');

    print('======================================================================= After Logout ============================================================================================');
    debugPrintState();
    final userMode = userBox.get('currentUser') as UserModel?;
       
      if (userMode != null) {
        final userId = userMode.userId;
        print('User ID in hive after logout out: $userId');
      } else {
        print('User not found in Hive.');
      }
    

    notifyListeners();
  }
}
