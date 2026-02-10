import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/local_storage.dart';
import '../models/auth_model.dart';

class AuthRepository {
  final DioClient _dioClient;
  final LocalStorage _localStorage;

  AuthRepository(this._dioClient, this._localStorage);

  Future<LoginResponse> login(String employeeId, String password) async {
    try {
      final idValue = int.tryParse(employeeId) ?? employeeId;

      final response = await _dioClient.dio.post(
        '/user/login',
        data: {'employeeId': idValue, 'password': password},
      );

      final data = response.data;
      if (data is! Map<String, dynamic>) {
        throw Exception('Server returned an unexpected format');
      }

      final status = data['status'];
      final message = data['message'] ?? 'Login failed';

      // If server returns status: false even with 200 OK
      if (status == false) {
        throw Exception(message);
      }

      if (response.statusCode == 200) {
        final loginResponse = LoginResponse.fromJson(data);
        if (loginResponse.token != null) {
          await _localStorage.saveToken(loginResponse.token!);
          return loginResponse;
        } else {
          throw Exception('Token not received from server');
        }
      } else {
        throw Exception(message);
      }
    } on DioException catch (e) {
      String message = 'Authentication failed';
      if (e.response?.data is Map) {
        message = e.response?.data['message'] ?? message;
      } else if (e.response?.statusCode == 400) {
        message = 'Invalid input format (400 Bad Request)';
      }
      throw Exception(message);
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception(e.toString());
    }
  }

  Future<UserModel> getUserInfo() async {
    try {
      final response = await _dioClient.dio.get('/user/get-user-info');
      final data = response.data;

      if (data is! Map<String, dynamic>) {
        throw Exception('Unexpected server response');
      }

      if (data['status'] == false) {
        throw Exception(data['message'] ?? 'Failed to fetch user info');
      }

      if (response.statusCode == 200) {
        // The API structure found in swagger shows user info under status 200 with data or direct properties.
        // Adjusting based on common patterns.
        final userData = data['message'] ?? data['data'] ?? data;
        return UserModel.fromJson(
          userData is Map<String, dynamic> ? userData : data,
        );
      } else {
        throw Exception('Failed to fetch user info');
      }
    } on DioException catch (e) {
      String message = 'Failed to fetch user info';
      if (e.response?.data is Map) {
        message = e.response?.data['message'] ?? message;
      }
      throw Exception(message);
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception(e.toString());
    }
  }

  Future<LoginResponse> signup(Map<String, dynamic> userData) async {
    try {
      final response = await _dioClient.dio.post(
        '/user/signup',
        data: userData,
      );

      final data = response.data;
      if (data is! Map<String, dynamic>) {
        throw Exception('Server returned an unexpected format');
      }

      if (data['status'] == false) {
        throw Exception(data['message'] ?? 'Signup failed');
      }

      final loginResponse = LoginResponse.fromJson(data);
      if (loginResponse.token != null) {
        await _localStorage.saveToken(loginResponse.token!);
        return loginResponse;
      } else {
        throw Exception('Account created but token not received');
      }
    } on DioException catch (e) {
      String message = 'Signup failed';
      if (e.response?.data is Map) {
        message = e.response?.data['message'] ?? message;
      }
      throw Exception(message);
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception(e.toString());
    }
  }

  Future<void> logout() async {
    await _localStorage.clearAll();
  }
}
