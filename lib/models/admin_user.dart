
class AdminUser {
  final String uid;
  final String email;
  final String role;
  final DateTime? lastLogin;

  AdminUser({
    required this.uid,
    required this.email,
    this.role = 'admin',
    this.lastLogin,
  });

  factory AdminUser.fromFirebase(dynamic user) {
    return AdminUser(
      uid: user.uid,
      email: user.email ?? '',
    );
  }
}
