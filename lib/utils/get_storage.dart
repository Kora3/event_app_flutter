import 'package:get_storage/get_storage.dart';

const String storageBoxKey = 'storageBox';

class DataStorage {
  final _storageBox = GetStorage(storageBoxKey);
  final _jwtKey = 'jwt';
  final _userKey = 'user';

  void saveToken(String data) {
    _storageBox.write(_jwtKey, data);
  }

  String getToken() {
    return _storageBox.read(_jwtKey) ?? '';
  }

  bool hasToken() {
    return getToken().isNotEmpty;
  }

  void clear() {
    _storageBox.erase();
  }

  void saveUser(Map<String, dynamic> user) {
    _storageBox.write(_userKey, user);
  }

  Map<String, dynamic>? getUser() {
    return _storageBox.read(_userKey);
  }
}
