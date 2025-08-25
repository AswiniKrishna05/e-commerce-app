import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class SignupViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  String? _errorMessage;
  bool _isLoading = false;

  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  Future<bool> signUp(String email, String password, String name) async {
    print('SignupViewModel.signUp called with email: $email');
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Basic validation
      if (email.isEmpty || password.isEmpty || name.isEmpty) {
        _errorMessage = "All fields are required.";
        _isLoading = false;
        notifyListeners();
        print('Validation failed: All fields are required');
        return false;
      }

      // Email validation
      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
        _errorMessage = "Please enter a valid email address.";
        _isLoading = false;
        notifyListeners();
        print('Validation failed: Invalid email');
        return false;
      }

      // Password validation
      if (password.length < 6) {
        _errorMessage = "Password must be at least 6 characters long.";
        _isLoading = false;
        notifyListeners();
        print('Validation failed: Password too short');
        return false;
      }

      print('All validations passed, calling AuthService...');
      final userCredential = await _authService.createUserWithEmailAndPassword(email, password, name);
      _isLoading = false;
      notifyListeners();
      
      if (userCredential != null) {
        print('Signup successful for user: ${userCredential.user?.email}');
        
        // Return success immediately if user credential is created
        print('User credential created successfully, returning true');
        return true;
      } else {
        _errorMessage = "Signup failed. Please try again.";
        notifyListeners();
        print('Signup failed: userCredential is null');
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      print('Signup error: $_errorMessage');
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}