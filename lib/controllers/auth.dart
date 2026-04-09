class Auth {
  bool checkAuth(String email, String password) {
    if (email == "test@gmail.com" && password == "1234") {
      return true;
    } else {
      return false;
    }
  }
}
