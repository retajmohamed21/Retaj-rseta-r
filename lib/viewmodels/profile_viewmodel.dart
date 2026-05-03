import 'package:flutter/foundation.dart';
import '../data/models/user_model.dart';
import '../data/repositories/user_repository.dart';

enum ViewState { idle, loading, success, error }

class ProfileViewModel extends ChangeNotifier {
  final IUserRepository _userRepository;

  ProfileViewModel({required IUserRepository userRepository})
      : _userRepository = userRepository;

  // State
  ViewState _state = ViewState.idle;
  UserModel? _user;
  bool _showLogoutDialog = false;
  bool _isLoggingOut = false;
  String? _errorMessage;

  // Getters
  ViewState get state => _state;
  UserModel? get user => _user;
  bool get showLogoutDialog => _showLogoutDialog;
  bool get isLoggingOut => _isLoggingOut;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == ViewState.loading;

  Future<void> loadProfile() async {
    _setState(ViewState.loading);
    try {
      _user = await _userRepository.getCurrentUser();
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  void showLogoutConfirmation() {
    _showLogoutDialog = true;
    notifyListeners();
  }

  void dismissLogoutDialog() {
    _showLogoutDialog = false;
    notifyListeners();
  }

  Future<bool> confirmLogout() async {
    _isLoggingOut = true;
    notifyListeners();
    try {
      final success = await _userRepository.logout();
      _isLoggingOut = false;
      _showLogoutDialog = false;
      if (success) _user = null;
      notifyListeners();
      return success;
    } catch (e) {
      _isLoggingOut = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  void _setState(ViewState newState) {
    _state = newState;
    notifyListeners();
  }
}
