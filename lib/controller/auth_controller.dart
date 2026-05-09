import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import '../constants/constants.dart';
import '../constants/server.dart';
import '../utils/get_storage.dart';
import '../widgets/custom_widgets.dart';

class AuthController {
  static Map<String, String> headers = {
    'Content-Type': 'application/json',
    'X-Application-Id': ServerKey.applicationId,
  };

  Map<String, String> authHeaders = {
    'Content-Type': 'application/json',
    'X-Application-Id': ServerKey.applicationId,
    'X-Auth-Token': DataStorage().jwt(),
  };

  static Map<String, dynamic> decodeResponse(http.Response res) {
    var decode = convert.jsonDecode(convert.utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
    return decode;
  }

  static void handleErrors(BuildContext context, http.Response res) {
    if (res.statusCode == 500) {
      showSnackBarMessage(context, errorTryLater);
    } else if (res.statusCode == 401) {
      Delete().delete();
    } else {
      var data = decodeResponse(res);
      showSnackBarMessage(context, data['detail'].toString());
    }
  }
}