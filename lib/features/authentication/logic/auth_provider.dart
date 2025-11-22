import 'package:flutter/material.dart';
import 'package:jects/features/authentication/data/model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jects/core/Widgets/custom_snackbar.dart';

final authProvider = NotifierProvider<AuthNotifier, UserModel>(
  AuthNotifier.new,
);

class AuthNotifier extends Notifier<UserModel> with ChangeNotifier {
  @override
  UserModel build() {
    return UserModel(isLoggedIn: false);
  }

  void login(String password, BuildContext context) async {
    if (password != state.password) {
      customSnackbar(
        'Invalid password',
        context: context,
        type: SnackType.error,
      );
      return;
    }

    state = UserModel(isLoggedIn: true);
    notifyListeners();
  }

  bool checkAuth() {
    return state.isLoggedIn ?? false;
  }

  void logout() {
    state = UserModel(isLoggedIn: false);
    notifyListeners();
  }
}
