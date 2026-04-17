import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../models/user_model.dart';

// ── Service Providers ─────────────────────────────────────────────────────

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final firestoreServiceProvider =
    Provider<FirestoreService>((ref) => FirestoreService());

final claudeApiServiceProvider = Provider((ref) {
  // Import claude_api_service
  return ref.read(firestoreServiceProvider); // placeholder — see actual file
});

// ── Firebase Auth State ───────────────────────────────────────────────────

final firebaseAuthProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});

// ── Current User (Firestore) ──────────────────────────────────────────────

final currentUserProvider = StreamProvider<UserModel?>((ref) {
  final authState = ref.watch(firebaseAuthProvider);
  return authState.when(
    data: (user) {
      if (user == null) return Stream.value(null);
      return ref.watch(firestoreServiceProvider).userStream(user.uid);
    },
    loading: () => Stream.value(null),
    error: (_, __) => Stream.value(null),
  );
});

// ── Auth Notifier ─────────────────────────────────────────────────────────

class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  AuthNotifier(this._authService) : super(const AsyncValue.data(null));

  final AuthService _authService;

  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _authService.signUpWithEmail(
          email: email,
          password: password,
          displayName: displayName,
        ));
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _authService.signInWithEmail(
          email: email,
          password: password,
        ));
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _authService.signInWithGoogle());
  }

  Future<void> signOut() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _authService.signOut());
  }

  void reset() => state = const AsyncValue.data(null);
}

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<void>>((ref) {
  return AuthNotifier(ref.watch(authServiceProvider));
});

// ── Onboarding Notifier ───────────────────────────────────────────────────

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier(this._firestore) : super(OnboardingState());

  final FirestoreService _firestore;

  void setLevel(UserLevel level) {
    state = state.copyWith(level: level);
  }

  void setCareerPath(CareerPath path) {
    state = state.copyWith(careerPath: path);
  }

  void setBranch(EngineeringBranch branch) {
    state = state.copyWith(branch: branch);
  }

  Future<void> saveToFirestore(String uid) async {
    if (state.level != null) {
      await _firestore.updateUserLevel(uid, state.level!);
    }
    if (state.careerPath != null) {
      await _firestore.updateCareerPath(uid, state.careerPath!);
    }
    if (state.branch != null) {
      await _firestore.updateEngineeringBranch(uid, state.branch!);
    }
    await _firestore.completeOnboarding(uid);
  }
}

class OnboardingState {
  final UserLevel? level;
  final CareerPath? careerPath;
  final EngineeringBranch? branch;

  OnboardingState({this.level, this.careerPath, this.branch});

  OnboardingState copyWith({
    UserLevel? level,
    CareerPath? careerPath,
    EngineeringBranch? branch,
  }) {
    return OnboardingState(
      level: level ?? this.level,
      careerPath: careerPath ?? this.careerPath,
      branch: branch ?? this.branch,
    );
  }
}

final onboardingProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
  return OnboardingNotifier(ref.watch(firestoreServiceProvider));
});
