import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/base_url.dart';


class AuthProvider extends ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// Signup
  Future<Map<String, dynamic>> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);

      final response = await http.post(
        Uri.parse(ApiUrls.signUp),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
        }),
      );

      final data = jsonDecode(response.body);

      return {
        "success":
        response.statusCode == 200 ||
            response.statusCode == 201,
        "message":
        data["message"] ??
            data["data"]?["message"] ??
            "Something went wrong",
        "data": data,
      };
    } catch (e) {
      return {
        "success": false,
        "message": e.toString(),
      };
    } finally {
      _setLoading(false);
    }
  }

  /// Login
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);

      final response = await http.post(
        Uri.parse(ApiUrls.login),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {

        // JWT TOKEN SAVE
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          "token",
          data["data"]["accessToken"], // API অনুযায়ী key change করবা
        );

        return {
          "success": true,
          "message": data["message"],
        };
      }

      return {
        "success": false,
        "message": data["message"],
      };
    } catch (e) {
      return {
        "success": false,
        "message": e.toString(),
      };
    } finally {
      _setLoading(false);
    }
  }
  /// Verify OTP
  Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String oneTimeCode,
  }) async {
    try {
      _setLoading(true);

      final response = await http.post(
        Uri.parse(ApiUrls.verifyOtp),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "email": email,
          "oneTimeCode": oneTimeCode,
        }),
      );

      final data = jsonDecode(response.body);

      return {
        "success": response.statusCode == 200,
        "message":
        data["message"] ??
            data["data"]?["message"] ??
            "OTP verification completed",
        "data": data,
      };
    } catch (e) {
      return {
        "success": false,
        "message": e.toString(),
      };
    } finally {
      _setLoading(false);
    }
  }
}