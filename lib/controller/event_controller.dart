import 'package:flutter/material.dart';
import '../models/event_model.dart';
import 'api_service.dart';

class EventController with ChangeNotifier {
  List<EventModel> _events = [];
  List<EventModel> get events => _events;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  
  String _error = '';
  String get error => _error;

  int _totalCount = 0;
  int get totalCount => _totalCount;

  Future<void> fetchEvents({String? search, bool isRefresh = false}) async {
    if (isRefresh) {
      _events = [];
    }
    
    _isLoading = true;
    _error = '';
    notifyListeners();
    
    try {
      final queryParams = {
        if (search != null && search.isNotEmpty) 'search': search,
        'skip': _events.length.toString(),
        'limit': '10',
      };

      final response = await ApiService.get('/events', queryParams: queryParams);
      final data = ApiService.handleResponse(response);
      
      _events.addAll((data['data'] as List).map((e) => EventModel.fromJson(e)).toList());
      _totalCount = data['totalCount'] as int;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<EventModel?> getEventDetails(String id) async {
    try {
      final response = await ApiService.get('/events/$id');
      final data = ApiService.handleResponse(response);
      return EventModel.fromJson(data);
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      return null;
    }
  }

  Future<bool> createEvent(Map<String, dynamic> eventData) async {
    _isLoading = true;
    _error = '';
    notifyListeners();
    try {
      final response = await ApiService.post('/events', eventData);
      ApiService.handleResponse(response);
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateEvent(String id, Map<String, dynamic> eventData) async {
    _isLoading = true;
    _error = '';
    notifyListeners();
    try {
      final response = await ApiService.put('/events/$id', eventData);
      ApiService.handleResponse(response);
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteEvent(String id) async {
    _isLoading = true;
    _error = '';
    notifyListeners();
    try {
      final response = await ApiService.delete('/events/$id');
      ApiService.handleResponse(response);
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
