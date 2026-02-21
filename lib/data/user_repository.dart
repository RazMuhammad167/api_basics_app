import '../domain/models/user_entity.dart';

abstract class UserRepository {
  Future<List<UserEntity>> getUsers(int page);
  Future<void> addUser(UserEntity user);
  Future<void> updateUser(UserEntity user);
  Future<void> deleteUser(int id);
}