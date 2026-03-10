import 'package:get_it/get_it.dart';
import '../features/accout/presentation/bloc/account_bloc.dart';
import '../features/home/presentation/bloc/home_bloc.dart';
import '../features/categories/presentation/bloc/categories_bloc.dart';
import '../features/cart/presentation/bloc/cart_bloc.dart';
//import '../features/account/presentation/bloc/account_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ==================== BLoCs ====================
  sl.registerFactory<HomeBloc>(() => HomeBloc());
  sl.registerFactory<CategoriesBloc>(() => CategoriesBloc());
  sl.registerFactory<CartBloc>(() => CartBloc());
  sl.registerFactory<AccountBloc>(() => AccountBloc());

  // ==================== Use Cases ====================
  // Add your use cases here

  // ==================== Repositories ====================
  // Add your repositories here

  // ==================== Data Sources ====================
  // Add your data sources here

  // ==================== External ====================
  // Add external dependencies here (Dio, SharedPreferences, etc.)
}