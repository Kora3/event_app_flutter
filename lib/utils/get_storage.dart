import 'package:get_storage/get_storage.dart';

/// Get box key
String storageBoxKey = 'storageBox';

final _storageBox = GetStorage(storageBoxKey);


class Delete {
  void delete() {
    _storageBox.erase();
  }
}

class DataStorage {
  final _jwtKey = 'jwt';
  final _userKey = 'user';

  void saveToken(String data) {
    _storageBox.write(_jwtKey, data);
  }
  Future<String> getJwt() async {
    final value = _storageBox.read(_jwtKey);
    if (value == null) {
      return '';
    } else {
      return value;
    }
  }
  String jwt() {
    final value = _storageBox.read(_jwtKey);
    if (value == null) {
      return '';
    } else {
      return value;
    }
  }

  Map<String, dynamic> getUser() {
    final value = _storageBox.read(_userKey);
    return value;
  }
  void saveUser(Map<String, dynamic> user) {
    _storageBox.write(_userKey, user);
  }
}
