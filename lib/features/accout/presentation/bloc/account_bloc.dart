import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'account_event.dart';
part 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  AccountBloc() : super(AccountInitial()) {
    on<LoadAccount>(_onLoadAccount);
    on<UpdateProfile>(_onUpdateProfile);
    on<Logout>(_onLogout);
  }

  Future<void> _onLoadAccount(
      LoadAccount event,
      Emitter<AccountState> emit,
      ) async {
    emit(AccountLoading());
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      emit(AccountLoaded());
    } catch (e) {
      emit(AccountError(message: e.toString()));
    }
  }

  Future<void> _onUpdateProfile(
      UpdateProfile event,
      Emitter<AccountState> emit,
      ) async {
    // Update profile logic
  }

  Future<void> _onLogout(
      Logout event,
      Emitter<AccountState> emit,
      ) async {
    emit(AccountInitial());
  }
}