import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class UserProvider with ChangeNotifier {
  List<User> _users = [];
  User? _currentUser;

  User? get currentUser => _currentUser;
  List<User> get allUsers => _users;

  /// Загрузка пользователей и текущего пользователя из SharedPreferences
  Future<void> loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Загружаем список пользователей
    final usersData = prefs.getString('users');
    if (usersData != null) {
      final List<dynamic> jsonList = json.decode(usersData);
      _users = jsonList.map((e) => User.fromJson(e)).toList();
    }

    // Устанавливаем текущего пользователя
    final currentUserId = prefs.getString('currentUserId');
    if (currentUserId != null) {
      try {
        _currentUser = _users.firstWhere((u) => u.id == currentUserId);
      } catch (_) {
        _currentUser = null;
      }
    }

    notifyListeners();
  }

  /// Сохранение пользователей и текущего пользователя в SharedPreferences
  Future<void> saveUsers() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(
      'users',
      json.encode(_users.map((u) => u.toJson()).toList()),
    );
    if (_currentUser != null) {
      prefs.setString('currentUserId', _currentUser!.id);
    }
  }

  /// Регистрация нового пользователя
  Future<bool> register(String email, String name, String password) async {
    if (_users.any((u) => u.email == email)) {
      return false; // пользователь с таким email уже существует
    }

    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: name,
      passwordHash: password, // тут можно добавить хеширование
    );

    _users.add(newUser);
    _currentUser = newUser;
    await saveUsers();
    notifyListeners();
    return true;
  }

  /// Авторизация
  Future<bool> login(String email, String password) async {
    try {
      final user = _users.firstWhere(
        (u) => u.email == email && u.passwordHash == password,
      );
      _currentUser = user;
      await saveUsers();
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Выход из аккаунта
  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('currentUserId');
    notifyListeners();
  }
}
