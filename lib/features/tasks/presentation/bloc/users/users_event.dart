sealed class UsersEvent {}

final class GetUsersListEvent extends UsersEvent {}

final class GetUserEvent extends UsersEvent {
  final String id;
  GetUserEvent(this.id);
}
