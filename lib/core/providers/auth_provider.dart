import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

// Auth state model
class AuthState {
  final bool isAuthenticated;
  final Map<String, dynamic>? user;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.isAuthenticated = false,
    this.user,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    Map<String, dynamic>? user,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

// Auth notifier
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState()) {
    _init();
  }

  Future<void> _init() async {
    await checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');
      final userData = prefs.getString('user_data');

      if (token != null && userData != null) {
        final user = json.decode(userData) as Map<String, dynamic>;
        state = state.copyWith(
          isAuthenticated: true,
          user: user,
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          isAuthenticated: false,
          user: null,
          isLoading: false,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isAuthenticated: false,
        user: null,
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> signIn(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate API call - replace with actual API endpoint
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock successful login - replace with actual API response
      final mockUser = {
        'id': '123',
        'email': email,
        'name': 'Test User',
        'role': 'student',
      };

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', 'mock_jwt_token');
      await prefs.setString('user_data', json.encode(mockUser));

      state = state.copyWith(
        isAuthenticated: true,
        user: mockUser,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> signInWithGoogle(String googleToken) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate Google sign-in - replace with actual Google auth
      await Future.delayed(const Duration(seconds: 1));
      
      final mockUser = {
        'id': 'google_123',
        'email': 'user@gmail.com',
        'name': 'Google User',
        'role': 'student',
      };

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', 'google_mock_token');
      await prefs.setString('user_data', json.encode(mockUser));

      state = state.copyWith(
        isAuthenticated: true,
        user: mockUser,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> signUp(String email, String password, String name) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate sign-up - replace with actual API endpoint
      await Future.delayed(const Duration(seconds: 1));
      
      final mockUser = {
        'id': 'new_123',
        'email': email,
        'name': name,
        'role': 'student',
      };

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', 'new_user_token');
      await prefs.setString('user_data', json.encode(mockUser));

      state = state.copyWith(
        isAuthenticated: true,
        user: mockUser,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
      await prefs.remove('user_data');

      state = const AuthState();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> updateUserProfile(Map<String, dynamic> updates) async {
    try {
      final currentUser = state.user;
      if (currentUser == null) return;

      final updatedUser = Map<String, dynamic>.from(currentUser);
      updatedUser.addAll(updates);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_data', json.encode(updatedUser));

      state = state.copyWith(user: updatedUser);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
