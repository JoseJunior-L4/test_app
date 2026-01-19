import '../../models/agent.dart';

abstract class AgentRepository {
  Future<List<Agent>> getAll();
  Future<List<Agent>> searchPaginated(String query, int limit, int offset);
  Future<List<Agent>> getPaginated(int limit, int offset);
  Future<Agent?> getById(int id);
  Future<Agent> create(Agent entity);
  Future<Agent> update(Agent entity);
  Future<void> delete(int id);
}
