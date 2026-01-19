import '../../models/property.dart';

abstract class PropertyRepository {
  Future<List<Property>> getAll();
  Future<List<Property>> searchPaginated(String query, int limit, int offset);
  Future<List<Property>> getPaginated(int limit, int offset);
  Future<Property?> getById(int id);
  Future<Property> create(Property entity);
  Future<Property> update(Property entity);
  Future<void> delete(int id);
}
