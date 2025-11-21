import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/config/routes/app_router.dart';
import 'package:movie_app/features/movies/presentation/bloc/movie_list_bloc.dart';
import 'package:movie_app/injection_container.dart';

void main() async {
  await initializeDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final router = AppRouter.router;
    return BlocProvider(
      create: (_) => sl<MovieListBloc>(),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: 'Poppins'),
        routerConfig: router,
        title: 'Mini Movie App',
      ),
    );
  }
}

