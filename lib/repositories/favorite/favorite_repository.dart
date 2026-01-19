import '../../models/favorite.dart';

abstract class FavoriteRepository {
  Future<List<Favorite>> getAll();
  Future<List<Favorite>> searchPaginated(String query, int limit, int offset);
  Future<List<Favorite>> getPaginated(int limit, int offset);
  Future<Favorite?> getById(int id);
  Future<Favorite> create(Favorite entity);
  Future<Favorite> update(Favorite entity);
  Future<void> delete(int id);
}
