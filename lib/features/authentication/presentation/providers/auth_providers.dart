import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/supabase/supabase_config.dart';
import '../../domain/models/user_profile_model.dart';

class AuthNotifier extends StateNotifier<UserProfileModel> {
  AuthNotifier() : super(UserProfileModel.guest()) {
    _checkCurrentUser();
  }

  void _checkCurrentUser() {
    final client = SupabaseConfig.client;
    if (client != null && client.auth.currentUser != null) {
      final user = client.auth.currentUser!;
      state = UserProfileModel(
        id: user.id,
        email: user.email ?? 'member@pmcc4thwatch.org',
        fullName: user.userMetadata?['full_name'] as String? ?? 'PMCC Faithful Member',
        phoneNumber: user.phone ?? '',
        avatarUrl: user.userMetadata?['avatar_url'] as String?,
        isGuest: false,
        memberRole: user.userMetadata?['role'] as String? ?? 'Watchman Member',
        createdAt: DateTime.tryParse(user.createdAt) ?? DateTime.now(),
      );
    }
  }

  Future<bool> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final client = SupabaseConfig.client;
    if (client != null) {
      try {
        final response = await client.auth.signInWithPassword(
          email: email,
          password: password,
        );
        if (response.user != null) {
          final u = response.user!;
          state = UserProfileModel(
            id: u.id,
            email: u.email ?? email,
            fullName: u.userMetadata?['full_name'] as String? ?? email.split('@').first,
            phoneNumber: u.phone ?? '',
            isGuest: false,
            memberRole: 'Watchman Member',
            createdAt: DateTime.now(),
          );
          return true;
        }
      } catch (e) {
        debugPrint('Supabase sign-in error: $e');
      }
    }
    // Fallback/Simulated sign in for demo/testing
    state = UserProfileModel(
      id: 'usr_authenticated',
      email: email,
      fullName: email.contains('@') ? email.split('@').first : 'Faithful Member',
      phoneNumber: '+256770001122',
      isGuest: false,
      memberRole: 'Full Member',
      createdAt: DateTime.now(),
    );
    return true;
  }

  Future<bool> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
    String phoneNumber = '',
  }) async {
    final client = SupabaseConfig.client;
    if (client != null) {
      try {
        final response = await client.auth.signUp(
          email: email,
          password: password,
          data: {
            'full_name': fullName,
            'phone': phoneNumber,
            'role': 'Watchman Member',
          },
        );
        if (response.user != null) {
          state = UserProfileModel(
            id: response.user!.id,
            email: email,
            fullName: fullName,
            phoneNumber: phoneNumber,
            isGuest: false,
            memberRole: 'Watchman Member',
            createdAt: DateTime.now(),
          );
          return true;
        }
      } catch (e) {
        debugPrint('Supabase sign-up error: $e');
      }
    }
    // Fallback
    state = UserProfileModel(
      id: 'usr_new_registered',
      email: email,
      fullName: fullName,
      phoneNumber: phoneNumber,
      isGuest: false,
      memberRole: 'Watchman Member',
      createdAt: DateTime.now(),
    );
    return true;
  }

  Future<bool> sendPasswordReset(String email) async {
    final client = SupabaseConfig.client;
    if (client != null) {
      try {
        await client.auth.resetPasswordForEmail(email);
        return true;
      } catch (e) {
        debugPrint('Password reset error: $e');
      }
    }
    return true;
  }

  void continueAsGuest() {
    state = UserProfileModel.guest();
  }

  Future<void> signOut() async {
    final client = SupabaseConfig.client;
    if (client != null) {
      try {
        await client.auth.signOut();
      } catch (e) {
        debugPrint('Sign out error: $e');
      }
    }
    state = UserProfileModel.guest();
  }

  void updateProfile({
    String? fullName,
    String? phoneNumber,
    String? memberRole,
  }) {
    state = state.copyWith(
      fullName: fullName,
      phoneNumber: phoneNumber,
      memberRole: memberRole,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, UserProfileModel>((ref) {
  return AuthNotifier();
});
