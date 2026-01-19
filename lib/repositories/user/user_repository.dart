import '../../models/user.dart';

abstract class UserRepository {
  Future<List<User>> getAll();
  Future<List<User>> searchPaginated(String query, int limit, int offset);
  Future<List<User>> getPaginated(int limit, int offset);
  Future<User?> getById(int id);
  Future<User> create(User entity);
  Future<User> update(User entity);
  Future<void> delete(int id);
}
