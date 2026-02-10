import '../../../core/network/dio_client.dart';
import '../../auth/models/auth_model.dart';

class DashboardRepository {
  final DioClient _dioClient;

  DashboardRepository(this._dioClient);

  Future<UserModel> getUserInfo() async {
    final response = await _dioClient.dio.get('/user/get-user-info');
    if (response.statusCode == 200) {
      return UserModel.fromJson(response.data['message'] ?? response.data);
    }
    throw Exception('Failed to fetch user info');
  }

  Future<List<dynamic>> getTodayTasks(String employeeId) async {
    final response = await _dioClient.dio.get('/task/today/$employeeId');
    if (response.statusCode == 200) {
      return response.data['data'] ?? [];
    }
    return [];
  }

  Future<List<dynamic>> getReceivedAnnouncements(String userId) async {
    final response = await _dioClient.dio.get(
      '/announcements/received/$userId',
    );
    if (response.statusCode == 200) {
      return response.data['data'] ?? [];
    }
    return [];
  }
}
