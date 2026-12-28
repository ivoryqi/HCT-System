import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether this run has a session.
///
/// There is no server in phase 1, so this is a local flag and nothing
/// more: it lasts as long as the app runs, it proves nothing, and the
/// sign-in screen says so in words. When the project is wired this is
/// replaced by the session provider that reads the real token.
final signedInProvider =
    NotifierProvider<SignedInController, bool>(SignedInController.new);

class SignedInController extends Notifier<bool> {
  @override
  bool build() => false;

  void signIn() => state = true;

  void signOut() => state = false;
}
