import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

Future<UserCredential?> signInWithGoogle() async {
  try {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) {
      return null;
    }

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    return await FirebaseAuth.instance.signInWithCredential(credential);
  } catch (e) {
    print('Error during Google sign-in: $e');
    return null;
  }
}

Future<UserCredential> signInWithGitHub() async {
  GithubAuthProvider githubProvider = GithubAuthProvider();

  githubProvider.addScope('read:user');
  githubProvider.addScope('user:email');

  return await FirebaseAuth.instance.signInWithProvider(githubProvider);
}

Future<void> signOut() async {
  await FirebaseAuth.instance.signOut();
}
