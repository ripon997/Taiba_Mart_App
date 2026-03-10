import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'config/routes/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/accout/presentation/bloc/account_bloc.dart';
import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/categories/presentation/bloc/categories_bloc.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
//import 'features/account/presentation/bloc/account_bloc.dart';
import 'di/injection_container.dart';

class TaibaMartApp extends StatelessWidget {
  const TaibaMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(
          create: (_) => sl<HomeBloc>(),
        ),
        BlocProvider<CategoriesBloc>(
          create: (_) => sl<CategoriesBloc>(),
        ),
        BlocProvider<CartBloc>(
          create: (_) => sl<CartBloc>(),
        ),
        BlocProvider<AccountBloc>(
          create: (_) => sl<AccountBloc>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Taiba Mart',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        routerConfig: AppRouter.router,
      ),
    );
  }
}