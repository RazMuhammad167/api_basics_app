import 'package:flutter/material.dart';
import '../../data/user_api_service.dart';
import '../../domain/models/user_entity.dart';

enum UserState { initial, loading, loaded, error }

class UserProvider extends ChangeNotifier {
  final UserApiService apiService;
  UserProvider(this.apiService);

  List<UserEntity> _allUsers = [];
  List<UserEntity> _filteredUsers = [];
  UserState _state = UserState.initial;
  String? _error;
  int _page = 1;
  bool _hasMore = true;

  List<UserEntity> get users => _filteredUsers;
  UserState get state => _state;
  String? get error => _error;
  bool get isLoading => _state == UserState.loading;

  // Task 6.3: Search Logic
  void search(String query) {
    if (query.isEmpty) {
      _filteredUsers = List.from(_allUsers);
    } else {
      _filteredUsers = _allUsers
          .where((u) => u.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // Task 6.3: Pagination Logic
  Future<void> fetchUsers({bool isRefresh = false}) async {
    if (isRefresh) {
      _page = 1;
      _allUsers.clear();
      _hasMore = true;
    }

    if (!_hasMore || _state == UserState.loading) return;

    _state = UserState.loading;
    notifyListeners();

    try {
      final results = await apiService.fetchUsers(_page);
      if (results.isEmpty) {
        _hasMore = false;
      } else {
        _allUsers.addAll(results);
        _filteredUsers = List.from(_allUsers); // Sync search list
        _page++;
      }
      _state = UserState.loaded;
    } catch (e) {
      _error = e.toString();
      _state = UserState.error;
    }
    notifyListeners();
  }
}