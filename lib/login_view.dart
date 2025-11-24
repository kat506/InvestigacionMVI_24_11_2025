import 'package:flutter/material.dart';
import 'login_viewmodel.dart';
import 'login_intent.dart';
import 'login_state.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final vm = LoginViewModel();
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login MVI Flutter")),
      body: StreamBuilder<LoginState>(
        stream: vm.stream,
        initialData: LoginState.initial(),
        builder: (context, snapshot) {
          final state = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(controller: userCtrl, decoration: const InputDecoration(labelText: "Usuario")),
                TextField(controller: passCtrl, decoration: const InputDecoration(labelText: "Contraseña"), obscureText: true),
                const SizedBox(height: 20),

                if (state.loading) const CircularProgressIndicator(),

                if (state.error != null)
                  Text(state.error!, style: const TextStyle(color: Colors.red)),

                ElevatedButton(
                  onPressed: () {
                    vm.dispatch(LoginPressed(userCtrl.text, passCtrl.text));
                  },
                  child: const Text("Login"),
                ),

                if (state.success)
                  const Text("Login exitoso ✔", style: TextStyle(color: Colors.green)),
              ],
            ),
          );
        },
      ),
    );
  }
}
