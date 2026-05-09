import 'dart:io';

class ServerKey {
  static const String applicationId = "appIdKey";
  
  static String get baseUrl {
    if (Platform.isAndroid) {
      return "http://10.0.2.2:1000/api";
    } else {
      return "http://localhost:1000/api";
    }
  }
}
