import 'package:flutter/material.dart';
import '../models/candidate_model.dart';
import '../models/vote_record.dart';
import '../dummy_data.dart';
import 'auth_provider.dart';

class VoteProvider extends ChangeNotifier {
  List<CandidateModel> _candidates = [];
  List<VoteRecord> _voteRecords = [];
  bool _isLoading = false;

  List<CandidateModel> get candidates => _candidates;
  List<VoteRecord> get voteRecords => _voteRecords;
  bool get isLoading => _isLoading;

  VoidCallback? _onVoteSuccess;
  void setOnVoteSuccess(VoidCallback callback) => _onVoteSuccess = callback;

  Future<void> loadCandidates() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 500));
    _candidates = List.from(DummyData.candidates);
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> castVote(String userId, String candidateId, AuthProvider authProvider) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));

    final hasVoted = _voteRecords.any((r) => r.userId == userId);
    if (hasVoted) {
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _voteRecords.add(VoteRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      candidateId: candidateId,
      timestamp: DateTime.now(),
    ));

    final idx = _candidates.indexWhere((c) => c.id == candidateId);
    if (idx != -1) {
      _candidates[idx] = _candidates[idx].copyWith(voteCount: _candidates[idx].voteCount + 1);
    }

    authProvider.setHasVoted(candidateId);
    _isLoading = false;
    notifyListeners();
    _onVoteSuccess?.call();
    return true;
  }

  CandidateModel? getCandidateById(String id) {
    try {
      return _candidates.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> loadVoteRecords() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 500));
    _voteRecords = List.from(DummyData.voteRecords);
    _isLoading = false;
    notifyListeners();
  }

  List<CandidateModel> getSortedCandidatesByVotes() {
    final sorted = List<CandidateModel>.from(_candidates);
    sorted.sort((a, b) => b.voteCount.compareTo(a.voteCount));
    return sorted;
  }

  void addCandidate(CandidateModel c) { _candidates.add(c); notifyListeners(); }
  void updateCandidate(CandidateModel c) {
    final i = _candidates.indexWhere((x) => x.id == c.id);
    if (i != -1) { _candidates[i] = c; notifyListeners(); }
  }
  void deleteCandidate(String id) { _candidates.removeWhere((c) => c.id == id); notifyListeners(); }
  void resetAllVotes() {
    _voteRecords.clear();
    for (int i = 0; i < _candidates.length; i++) {
      _candidates[i] = _candidates[i].copyWith(voteCount: 0);
    }
    notifyListeners();
  }
}