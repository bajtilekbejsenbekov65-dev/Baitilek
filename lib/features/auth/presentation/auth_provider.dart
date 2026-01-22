import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../src/data/models/models.dart';
import '../../../../src/data/services/mock_database.dart';

class AuthState {
  final UserModel? user;
  final bool isAuthenticated;
  AuthState({this.user, this.isAuthenticated = false});
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return AuthState();
  }

  Future<bool> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    final db = ref.read(mockDatabaseProvider);
    final user = db.login(email, password);
    if (user != null) {
      state = AuthState(user: user, isAuthenticated: true);
      return true;
    }
    return false;
  }

  Future<void> register(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final db = ref.read(mockDatabaseProvider);
    db.register(name, email, password);
    // Auto login after register?
    login(email, password);
  }

  void logout() {
    state = AuthState();
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);