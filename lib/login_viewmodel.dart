import 'dart:async';
import 'login_intent.dart';
import 'login_state.dart';

class LoginViewModel {
  final _controller = StreamController<LoginState>.broadcast();
  LoginState _state = LoginState.initial();

  Stream<LoginState> get stream => _controller.stream;

  void dispatch(LoginIntent intent) {
    if (intent is LoginPressed) {
      _login(intent.user, intent.pass);
    }
  }

  void _emit(LoginState state) {
    _state = state;
    _controller.add(_state);
  }

  Future<void> _login(String user, String pass) async {
    _emit(_state.copyWith(loading: true));

    await Future.delayed(const Duration(seconds: 1)); // Simula proceso

    if (user == "admin" && pass == "123") {
      _emit(LoginState(loading: false, success: true));
    } else {
      _emit(LoginState(loading: false, success: false, error: "Usuario o contraseña incorrecta"));
    }
  }
}
