import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/di/service_locator.dart';

final splashProvider = FutureProvider<bool>((ref) async {
  try {
    // Check if user is already authenticated
    final authRepository = ref.watch(authRepositoryProvider);
    final currentUser = authRepository.getCurrentUser();

    // If user exists, navigate to home, otherwise to login
    return currentUser != null;
  } catch (e) {
    // On error, redirect to login
    return false;
  }
});
