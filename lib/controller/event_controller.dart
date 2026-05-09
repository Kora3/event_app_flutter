import 'dart:convert' as convert;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../constants/server.dart';
import '../models/event_model.dart';
import '../utils/get_storage.dart';
import 'auth_controller.dart';

class EventController {
  Future<List<EventModel>> getEvents({String? search}) async {
    try {
      String url = "${ServerKey.serverUrl}/events";
      if (search != null && search.isNotEmpty) {
        url += "?search=$search";
      }
      
      final response = await http.get(
        Uri.parse(url),
        headers: AuthController.headers,
      );

      if (response.statusCode == 200) {
        List<dynamic> data = convert.jsonDecode(convert.utf8.decode(response.bodyBytes));
        return data.map((e) => EventModel.fromJson(e)).toList();
      } else {
        return [];
      }
    } catch (e) {
      debugPrint("Error fetching events: $e");
      return [];
    }
  }

  Future<EventModel?> getEventDetails(String id) async {
    try {
      final response = await http.get(
        Uri.parse("${ServerKey.serverUrl}/events/$id"),
        headers: AuthController.headers,
      );

      if (response.statusCode == 200) {
        return EventModel.fromJson(AuthController.decodeResponse(response));
      } else {
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching event details: $e");
      return null;
    }
  }

  Future<bool> registerToEvent(BuildContext context, String eventId, Map<String, dynamic> userData) async {
    try {
      final response = await http.post(
        Uri.parse("${ServerKey.serverUrl}/events/$eventId/register"),
        headers: AuthController.headers,
        body: convert.jsonEncode(userData),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        var data = AuthController.decodeResponse(response);
        if (data.containsKey('token')) {
          DataStorage().saveToken(data['token']);
        }
        return true;
      } else {
        AuthController.handleErrors(context, response);
        return false;
      }
    } catch (e) {
      debugPrint("Error registering to event: $e");
      return false;
    }
  }
}
