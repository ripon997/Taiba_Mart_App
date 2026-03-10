import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'categories_event.dart';
part 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  CategoriesBloc() : super(CategoriesInitial()) {
    on<LoadCategories>(_onLoadCategories);
  }

  Future<void> _onLoadCategories(
      LoadCategories event,
      Emitter<CategoriesState> emit,
      ) async {
    emit(CategoriesLoading());
    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(CategoriesLoaded());
    } catch (e) {
      emit(CategoriesError(message: e.toString()));
    }
  }
}