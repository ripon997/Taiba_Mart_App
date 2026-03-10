part of 'account_bloc.dart';

abstract class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object?> get props => [];
}

class LoadAccount extends AccountEvent {
  const LoadAccount();
}

class UpdateProfile extends AccountEvent {
  final String name;
  final String email;

  const UpdateProfile({
    required this.name,
    required this.email,
  });

  @override
  List<Object?> get props => [name, email];
}

class Logout extends AccountEvent {
  const Logout();
}