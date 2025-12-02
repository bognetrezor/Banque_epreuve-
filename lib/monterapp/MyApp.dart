import 'package:bank_epreuve_2/di/injection_container.dart';
import 'package:bank_epreuve_2/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:bank_epreuve_2/features/authentication/presentation/bloc/auth_event.dart';
import 'package:bank_epreuve_2/router/app_router.dart';
import 'package:bank_epreuve_2/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Banque d\'Épreuves',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [
          // BLoC Authentication - pour la nouvelle architecture
          BlocProvider<AuthBloc>(
            create: (context) {
              final bloc = sl<AuthBloc>();
              // Vérifier le statut auth au démarrage
              bloc.add(const CheckAuthStatusRequested());
              return bloc;
            },
          ),
        ],
        child: const AppRouter(),
      ),
    );
  }
}
