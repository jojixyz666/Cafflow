class LoginCredentials {
  const LoginCredentials({required this.emailOrPhone, required this.password});

  final String emailOrPhone;
  final String password;

  String get normalizedEmailOrPhone => emailOrPhone.trim();

  bool get hasRequiredFields =>
      normalizedEmailOrPhone.isNotEmpty && password.isNotEmpty;
}
