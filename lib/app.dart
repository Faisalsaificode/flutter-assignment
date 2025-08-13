import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'features/auth/presentation/bloc/login_bloc.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/home/data/picsum_repository.dart';
import 'features/home/data/picsum_service.dart';
import 'features/home/presentation/bloc/images_bloc.dart';
import 'features/home/presentation/pages/home_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = PicsumRepository(PicsumService());
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LoginBloc()),
        BlocProvider(create: (_) => ImagesBloc(repo)),
      ],
      child: MaterialApp(
        title: 'Assignment: Login + Picsum',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          textTheme: GoogleFonts.montserratTextTheme(),
          useMaterial3: true,
        ),
        routes: {
          '/': (_) => const LoginPage(),
          '/home': (_) => const HomePage(),
        },
      ),
    );
  }
}
