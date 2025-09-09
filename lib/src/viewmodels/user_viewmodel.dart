import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/address.dart';

class UserViewModel extends ChangeNotifier {
  User? _user;

  User? get user => _user;

  void createUser(String firstName, String lastName, DateTime birthDate) {
    _user = User(
      firstName: firstName,
      lastName: lastName,
      birthDate: birthDate
    );
    notifyListeners();
  }

  void addAddress(Address address) {
    _user?.addresses = [
      ..._user!.addresses,
      address
    ];
    notifyListeners();
  }
}
