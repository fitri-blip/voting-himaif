import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../dummy_data.dart';

class AdminProvider extends ChangeNotifier {
  List<UserModel> _voters = [];
  bool _isLoading = false;

  List<UserModel> get voters => _voters;
  bool get isLoading => _isLoading;
  
  int get totalVoters => _voters.length;
  int get votedCount => _voters.where((v) => v.hasVoted).length;
  int get notVotedCount => _voters.where((v) => !v.hasVoted).length;

  Future<void> loadVoters() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));
    _voters = List.from(DummyData.users.where((u) => u.role == 'user'));
    
    _isLoading = false;
    notifyListeners();
  }

  void addVoter(UserModel voter) {
    _voters.add(voter);
    notifyListeners();
  }

  void updateVoter(UserModel updatedVoter) {
    final index = _voters.indexWhere((v) => v.id == updatedVoter.id);
    if (index != -1) {
      _voters[index] = updatedVoter;
      notifyListeners();
    }
  }

  void deleteVoter(String voterId) {
    _voters.removeWhere((v) => v.id == voterId);
    notifyListeners();
  }
}