import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/transaction_model.dart';

class WalletProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isSetupComplete = false;

  String _currency = 'IDR';
  double _balance = 0.0;

  List<TransactionModel> _transactions = [];

  // Tambahan untuk autentikasi sederhana
  String? _email;
  String? _password;

  // ================= GETTER =================
  bool get isLoggedIn => _isLoggedIn;
  bool get isSetupComplete => _isSetupComplete;
  String get currency => _currency;
  double get balance => _balance;
  List<TransactionModel> get transactions => _transactions;
  String? get email => _email;

  WalletProvider() {
    loadData();
  }

  // ================= AUTH =================
  Future<bool> login(String email, String pass) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('email');
    final savedPass = prefs.getString('password');
    if (savedEmail == null || savedPass == null) {
      // Belum register
      return false;
    }
    if (email == savedEmail && pass == savedPass) {
      _isLoggedIn = true;
      _email = email;
      _password = pass;
      await saveData();
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> register(String email, String pass) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('email');
    if (savedEmail != null) {
      // Sudah ada user terdaftar
      return false;
    }
    _isLoggedIn = true;
    _email = email;
    _password = pass;
    await saveData();
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    await saveData();
    notifyListeners();
  }

  // ================= SETUP =================
  void setCurrency(String value) {
    _currency = value;
    saveData();
    notifyListeners();
  }

  void setInitialBalance(double value) {
    _balance = value;
    saveData();
    notifyListeners();
  }

  void finishSetup() {
    _isSetupComplete = true;
    saveData();
    notifyListeners();
  }

  // ================= TRANSACTION =================
  void addTransaction(TransactionModel trx) {
    _transactions.insert(0, trx);

    if (trx.type == TransactionType.income) {
      _balance += trx.amount;
    } else {
      _balance -= trx.amount;
    }

    saveData();
    notifyListeners();
  }

  // ================= STORAGE =================
  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    prefs.setBool('isLoggedIn', _isLoggedIn);
    prefs.setBool('isSetupComplete', _isSetupComplete);
    prefs.setString('currency', _currency);
    prefs.setDouble('balance', _balance);
    if (_email != null) prefs.setString('email', _email!);
    if (_password != null) prefs.setString('password', _password!);

    prefs.setString(
      'transactions',
      jsonEncode(_transactions.map((e) => e.toMap()).toList()),
    );
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    _isSetupComplete = prefs.getBool('isSetupComplete') ?? false;
    _currency = prefs.getString('currency') ?? 'IDR';
    _balance = prefs.getDouble('balance') ?? 0.0;
    _email = prefs.getString('email');
    _password = prefs.getString('password');

    final trxString = prefs.getString('transactions');
    if (trxString != null) {
      final List list = jsonDecode(trxString);
      _transactions =
          list.map((e) => TransactionModel.fromMap(e)).toList();
    }

    notifyListeners();
  }
}
