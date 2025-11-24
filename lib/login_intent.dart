abstract class LoginIntent {}

class LoginPressed extends LoginIntent {
  final String user;
  final String pass;

  LoginPressed(this.user, this.pass);
}
