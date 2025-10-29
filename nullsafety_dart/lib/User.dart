import 'dart:io';
class User {
  String username;
  String password;
  String? phoneNumber;
  String? address;
  late String email;

  User({
    required this.username,
    required this.password,
    this.phoneNumber,
    this.address,
  });
}
class AuthService {
  final List<User> _users = [
    User(username: 'niharika', password: '1234', phoneNumber: '9999999999'),
    User(username: 'minee', password: 'abcd'),
  ];

  User? login(String username, String password) {
    for (var user in _users) {
      if (user.username == username && user.password == password) {
        print(' Login Successful for $username');
        return user;
      }
    }
    print(' Invalid username or password');
    return null;
  }
}
class ProfileService {
  void loadUserProfile(User user) {
    user.email = '${user.username}@gmail.com';
    print('\n User Profile Details:');
    print(' Username: ${user.username}');
    print(' Email: ${user.email}');
    print(' Phone: ${user.phoneNumber ?? "Not Provided"}');
    print(' Address: ${user.address ?? "Not Provided"}');
  }
}
void main() {
  AuthService authService = AuthService();
  ProfileService profileService = ProfileService();

  print('<<Login Info >>');
  stdout.write('Enter username: ');
  String username = stdin.readLineSync() ?? '';

  stdout.write('Enter password: ');
  String password = stdin.readLineSync() ?? '';

  User? loggedInUser = authService.login(username, password);

  if (loggedInUser != null) {
    profileService.loadUserProfile(loggedInUser);
  } else {
    print(' Profile not loaded because login failed.');
  }
}
