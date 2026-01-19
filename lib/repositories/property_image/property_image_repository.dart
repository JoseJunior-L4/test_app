import '../../models/property_image.dart';

abstract class PropertyimageRepository {
  Future<List<Propertyimage>> getAll();
  Future<List<Propertyimage>> searchPaginated(String query, int limit, int offset);
  Future<List<Propertyimage>> getPaginated(int limit, int offset);
  Future<Propertyimage?> getById(int id);
  Future<Propertyimage> create(Propertyimage entity);
  Future<Propertyimage> update(Propertyimage entity);
  Future<void> delete(int id);
}
