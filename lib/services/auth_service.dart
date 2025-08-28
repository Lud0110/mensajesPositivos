import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Método para registrarse
  Future<String> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return "success";
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          return 'Este correo ya está registrado.';
        case 'invalid-email':
          return 'El correo es inválido.';
        case 'weak-password':
          return 'La contraseña es muy débil.';
        default:
          return 'Error: ${e.message}';
      }
    } catch (_) {
      return 'Error inesperado, intenta de nuevo.';
    }
  }

  // Método para iniciar sesión
  Future<String> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return "success";
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          return 'No se encontró un usuario con ese correo.';
        case 'wrong-password':
          return 'La contraseña es incorrecta.';
        case 'invalid-email':
          return 'El correo es inválido.';
        default:
          return 'Error: ${e.message}';
      }
    } catch (_) {
      return 'Error inesperado, intenta de nuevo.';
    }
  }

  // Alias compatible con tu LoginScreen
  Future<String> signInWithEmailPassword(String email, String password) {
    return login(email, password);
  }

  // Método para cerrar sesión
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Verifica si hay usuario autenticado
  User? get currentUser => _auth.currentUser;

  // 📌 Nuevo método: Obtener el email del usuario autenticado
  Future<String?> getCurrentUserEmail() async {
    return _auth.currentUser?.email;
  }
}
