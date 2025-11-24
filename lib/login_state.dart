class LoginState {
  final bool loading;
  final bool success;
  final String? error;

  LoginState({
    required this.loading,
    required this.success,
    this.error,
  });

  factory LoginState.initial() => LoginState(
    loading: false,
    success: false,
  );

  LoginState copyWith({
    bool? loading,
    bool? success,
    String? error,
  }) {
    return LoginState(
      loading: loading ?? this.loading,
      success: success ?? this.success,
      error: error,
    );
  }
}
