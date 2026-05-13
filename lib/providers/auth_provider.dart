import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../dummy_data.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.role == 'admin';
  String? get errorMessage => _errorMessage;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));

    UserModel? foundUser;
    for (var user in DummyData.users) {
      if (user.email.toLowerCase() == email.toLowerCase()) {
        foundUser = user;
        break;
      }
    }

    if (foundUser != null && password == 'password123') {
      _currentUser = foundUser;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _errorMessage = foundUser == null ? 'Email tidak ditemukan' : 'Password salah';
    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));

    bool emailExists = false;
    for (var user in DummyData.users) {
      if (user.email.toLowerCase() == email.toLowerCase()) {
        emailExists = true;
        break;
      }
    }

    if (emailExists) {
      _errorMessage = 'Email sudah terdaftar';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    final newUser = UserModel(
      id: 'user${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      role: 'user',
      hasVoted: false,
    );
    DummyData.users.add(newUser);
    _currentUser = newUser;
    _isLoading = false;
    notifyListeners();
    return true;
  }

  void updateProfile({String? name, String? phone, String? address, String? photoUrl}) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(name: name, phone: phone, address: address, photoUrl: photoUrl);
      notifyListeners();
    }
  }

  void setHasVoted(String candidateId) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(hasVoted: true, votedCandidateId: candidateId);
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }
}