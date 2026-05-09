import 'package:flutter/material.dart';
import '../models/registration_model.dart';
import '../utils/get_storage.dart';
import 'api_service.dart';

class RegistrationController with ChangeNotifier {
  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;
  
  String _error = '';
  String get error => _error;

  String? _lastToken;
  String? get lastToken => _lastToken;

  Future<bool> register(String eventId, String firstName, String lastName, String email) async {
    _isSubmitting = true;
    _error = '';
    notifyListeners();
    
    try {
      final userData = {
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
      };
      
      final response = await ApiService.post('/events/$eventId/register', userData);
      final data = ApiService.handleResponse(response);
      
      _lastToken = data['token'] as String;
      DataStorage().saveToken(_lastToken!);
      
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<List<RegistrationModel>> getParticipants(String eventId) async {
    try {
      final response = await ApiService.get('/events/$eventId/registrations');
      final data = ApiService.handleResponse(response) as List;
      return data.map((e) => RegistrationModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<bool> cancelRegistration(String registrationId) async {
    _isSubmitting = true;
    _error = '';
    notifyListeners();
    try {
      final response = await ApiService.delete('/registrations/$registrationId');
      ApiService.handleResponse(response);
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}
