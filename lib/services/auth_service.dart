// lib/services/auth_service.dart
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AuthService {
  bool _useMock = false;
  Map<String, dynamic>? _activeMockUser;

  FirebaseAuth get _auth => FirebaseAuth.instance;
  FirebaseFirestore get _db => FirebaseFirestore.instance;

  AuthService() {
    _init();
  }

  Future<void> _init() async {
    try {
      Firebase.app();
      _useMock = false;
    } catch (e) {
      _useMock = true;
      debugPrint('AuthService: Firebase not initialized. Using Mock Mode with Persistence.');
      await _loadPersistedMockUser();
    }
  }

  Future<void> _loadPersistedMockUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString('active_mock_user');
    if (userData != null) {
      _activeMockUser = json.decode(userData);
    }
  }

  Future<void> _saveToMockDB(Map<String, dynamic> user) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> users = prefs.getStringList('mock_db') ?? [];
    
    // Remove old entry if exists (by email)
    users.removeWhere((u) {
      final decoded = json.decode(u);
      return decoded['email'] == user['email'];
    });
    
    users.add(json.encode(user));
    await prefs.setStringList('mock_db', users);
  }

  // Stream of auth state changes
  Stream<User?> get authStateChanges {
    if (_useMock) return Stream.value(null);
    return _auth.authStateChanges();
  }

  User? get currentUser {
    if (_useMock) return null;
    return _auth.currentUser;
  }

  // ─── Sign Up ───────────────────────────────────────────────────────────────
  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    if (_useMock) {
      await Future.delayed(const Duration(milliseconds: 800));
      final newUser = {
        'uid': 'mock_${DateTime.now().millisecondsSinceEpoch}',
        'fullName': fullName,
        'email': email,
        'password': password,
        'balance': 250000.00,
        'accountNumber': _generateAccountNumber(),
      };
      _activeMockUser = newUser;
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('active_mock_user', json.encode(newUser));
      await _saveToMockDB(newUser);
      return;
    }

    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await cred.user!.updateDisplayName(fullName);

    await _db.collection('users').doc(cred.user!.uid).set({
      'uid': cred.user!.uid,
      'fullName': fullName,
      'email': email,
      'balance': 250000.00,
      'accountNumber': _generateAccountNumber(),
      'createdAt': FieldValue.serverTimestamp(),
      'transactions': [],
    });
  }

  // ─── Login ─────────────────────────────────────────────────────────────────
  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (_useMock) {
      await Future.delayed(const Duration(milliseconds: 800));
      
      // Check Demo Account
      if (email == 'demo@nexabank.com' && password == 'password') {
        _activeMockUser = {
          'uid': 'mock_demo',
          'fullName': 'Demo User',
          'email': email,
          'balance': 250000.00,
          'accountNumber': 'NXB778899',
        };
        return;
      }

      // Check Mock Database
      final prefs = await SharedPreferences.getInstance();
      List<String> users = prefs.getStringList('mock_db') ?? [];
      for (var u in users) {
        Map<String, dynamic> user = json.decode(u);
        if (user['email'] == email && user['password'] == password) {
          _activeMockUser = user;
          await prefs.setString('active_mock_user', json.encode(user));
          return;
        }
      }
      
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'Invalid email or password.',
      );
    }
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // ─── Logout ────────────────────────────────────────────────────────────────
  Future<void> logout() async {
    if (_useMock) {
      _activeMockUser = null;
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('active_mock_user');
      return;
    }
    await _auth.signOut();
  }

  // ─── Password Reset ────────────────────────────────────────────────────────
  Future<void> sendPasswordResetEmail(String email) async {
    if (_useMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      return;
    }
    await _auth.sendPasswordResetEmail(email: email);
  }

  // ─── Fetch User Data ───────────────────────────────────────────────────────
  Future<Map<String, dynamic>?> getUserData() async {
    if (_useMock) return _activeMockUser;

    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _db.collection('users').doc(user.uid).get();
    return doc.data();
  }

  // ─── Helpers ───────────────────────────────────────────────────────────────
  String _generateAccountNumber() {
    final now = DateTime.now().millisecondsSinceEpoch;
    return 'NXB${now.toString().substring(5)}';
  }
}
