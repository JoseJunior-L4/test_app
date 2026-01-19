import '../../models/appointment.dart';

abstract class AppointmentRepository {
  Future<List<Appointment>> getAll();
  Future<List<Appointment>> searchPaginated(String query, int limit, int offset);
  Future<List<Appointment>> getPaginated(int limit, int offset);
  Future<Appointment?> getById(int id);
  Future<Appointment> create(Appointment entity);
  Future<Appointment> update(Appointment entity);
  Future<void> delete(int id);
}
