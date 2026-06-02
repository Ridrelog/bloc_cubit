import 'package:bloc_cubit/auth/auth_cubit.dart';
import 'package:bloc_cubit/core/theme/theme_cubit.dart';
import 'package:bloc_cubit/login/bloc/login_bloc.dart';
import 'package:bloc_cubit/login/repository/login_repository.dart';
import 'package:bloc_cubit/posts/bloc/post_bloc.dart';
import 'package:bloc_cubit/posts/bloc/post_event.dart';
import 'package:bloc_cubit/posts/view/posts_page.dart';
import 'package:bloc_cubit/register/bloc/register_bloc.dart';
import 'package:bloc_cubit/register/repository/register_repository.dart';
import 'package:bloc_cubit/register/view/register_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_cubit/counter/cubit/counter_cubit.dart';
import 'package:bloc_cubit/home/view/home_page.dart';
import 'package:bloc_cubit/counter/view/counter_page.dart';
import 'package:bloc_cubit/login/view/login_page.dart';
import 'package:http/http.dart' as http;

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) => LoginRepository(httpClient: http.Client()),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => CounterCubit()),
          BlocProvider(
            create: (_) =>
                PostBloc(httpClient: http.Client())..add(PostFetched()),
          ),
          BlocProvider(create: (_) => ThemeCubit()),
          BlocProvider(
            create: (context) =>
                LoginBloc(loginRepository: context.read<LoginRepository>()),
          ),
          BlocProvider(create: (_) => AuthCubit()),
          RepositoryProvider(
            create: (_) => RegisterRepository(httpClient: http.Client()),
          ),
          BlocProvider(
            create: (context) => RegisterBloc(
              registerRepository: context.read<RegisterRepository>(),
            ),
          ),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp(
              theme: ThemeData.light(),
              darkTheme: ThemeData.dark(),
              themeMode: context.watch<ThemeCubit>().state,
              debugShowCheckedModeBanner: false,
              initialRoute: '/login',
              routes: {
                '/home': (_) => const HomePage(),
                '/counter': (_) => const CounterPage(),
                '/posts': (_) => const PostsPage(),
                '/login': (_) => const LoginPage(),
                '/register': (_) => const RegisterPage(),
              },
            );
          },
        ),
      ),
    );
  }
}
