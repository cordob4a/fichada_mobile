// lib/auth_service.dart
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  // Si más adelante validamos ID token en backend, podés setear serverClientId (Web client ID).
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );

  GoogleSignInAccount? currentUser;

  Future<GoogleSignInAccount?> signIn() async {
    currentUser = await _googleSignIn.signIn();
    return currentUser;
  }

  Future<GoogleSignInAccount?> signInSilently() async {
    currentUser = await _googleSignIn.signInSilently();
    return currentUser;
  }

  Future<void> signOut() async {
    await _googleSignIn.disconnect();
    currentUser = null;
  }

  String? get email => currentUser?.email;
  String? get displayName => currentUser?.displayName;
  String? get avatarUrl => currentUser?.photoUrl;
}
