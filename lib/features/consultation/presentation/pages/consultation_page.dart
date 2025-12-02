import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../di/injection_container.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../authentication/presentation/bloc/auth_bloc.dart';
import '../../../authentication/presentation/bloc/auth_event.dart';
import '../../../authentication/presentation/bloc/auth_state.dart';
import '../../../epreuve_management/presentation/pages/add_epreuve_page.dart';
import '../../domain/entities/epreuve.dart';
import '../../domain/entities/filiere.dart';
import '../../domain/entities/matiere.dart';
import '../../domain/entities/niveau.dart';
import '../../domain/entities/session.dart';
import '../bloc/consultation_bloc.dart';
import '../bloc/consultation_event.dart';
import '../bloc/consultation_state.dart';

/// Page principale de consultation des épreuves avec Clean Architecture + BLoC
class ConsultationPage extends StatelessWidget {
  const ConsultationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ConsultationBloc>()
        ..add(const LoadNiveauxRequested()), // Charger les niveaux au démarrage
      child: const ConsultationPageContent(),
    );
  }
}

class ConsultationPageContent extends StatelessWidget {
  const ConsultationPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConsultationBloc, ConsultationState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.background,
          drawer: _buildDrawer(context),
          appBar: AppBar(
            backgroundColor: AppColors.primary,
            elevation: 0,
            title: Text(
              _getTitle(state),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            leading: _canGoBack(state)
                ? IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      context.read<ConsultationBloc>().add(
                        const NavigateBackRequested(),
                      );
                    },
                  )
                : null,
            actions: [
              IconButton(
                icon: const Icon(Icons.search, color: Colors.white),
                onPressed: () {
                  // TODO: Implémenter la recherche
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Recherche à implémenter')),
                  );
                },
              ),
            ],
          ),
          body: _buildBody(context, state),
        );
      },
    );
  }

  /// Construit le corps de la page selon l'état
  Widget _buildBody(BuildContext context, ConsultationState state) {
    if (state is ConsultationLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (state is ConsultationError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 60, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              state.message,
              style: const TextStyle(fontSize: 16, color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<ConsultationBloc>().add(
                  const LoadNiveauxRequested(),
                );
              },
              child: const Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    if (state is ConsultationNiveauxLoaded) {
      return _buildNiveauxGrid(context, state.niveaux);
    }

    if (state is ConsultationFilieresLoaded) {
      return _buildFilieresGrid(context, state.filieres);
    }

    if (state is ConsultationMatieresLoaded) {
      return _buildMatieresGrid(context, state.matieres);
    }

    if (state is ConsultationSessionsLoaded) {
      return _buildSessionsGrid(context, state.sessions);
    }

    if (state is ConsultationEpreuvesLoaded) {
      return _buildEpreuvesList(context, state.epreuves);
    }

    return const Center(child: Text('État inconnu'));
  }

  /// Grid pour les niveaux
  Widget _buildNiveauxGrid(BuildContext context, List<Niveau> niveaux) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.5,
        ),
        itemCount: niveaux.length,
        itemBuilder: (context, index) {
          final niveau = niveaux[index];
          return _buildCard(
            context: context,
            title: niveau.nom,
            icon: Icons.school,
            onTap: () {
              context.read<ConsultationBloc>().add(
                NavigateToFilieresRequested(niveau.nom),
              );
            },
          );
        },
      ),
    );
  }

  /// Grid pour les filières
  Widget _buildFilieresGrid(BuildContext context, List<Filiere> filieres) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.5,
        ),
        itemCount: filieres.length,
        itemBuilder: (context, index) {
          final filiere = filieres[index];
          return _buildCard(
            context: context,
            title: filiere.nom,
            icon: Icons.business_center,
            onTap: () {
              context.read<ConsultationBloc>().add(
                NavigateToMatieresRequested(filiere.nom),
              );
            },
          );
        },
      ),
    );
  }

  /// Grid pour les matières
  Widget _buildMatieresGrid(BuildContext context, List<Matiere> matieres) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.5,
        ),
        itemCount: matieres.length,
        itemBuilder: (context, index) {
          final matiere = matieres[index];
          return _buildCard(
            context: context,
            title: matiere.nom,
            icon: Icons.book,
            onTap: () {
              context.read<ConsultationBloc>().add(
                NavigateToSessionsRequested(matiere.nom),
              );
            },
          );
        },
      ),
    );
  }

  /// Grid pour les sessions
  Widget _buildSessionsGrid(BuildContext context, List<Session> sessions) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.5,
        ),
        itemCount: sessions.length,
        itemBuilder: (context, index) {
          final session = sessions[index];
          return _buildCard(
            context: context,
            title: session.periode,
            subtitle: 'Année ${session.annee}',
            icon: Icons.calendar_today,
            onTap: () {
              context.read<ConsultationBloc>().add(
                NavigateToEpreuvesRequested(session.periode),
              );
            },
          );
        },
      ),
    );
  }

  /// Liste des épreuves
  Widget _buildEpreuvesList(BuildContext context, List<Epreuve> epreuves) {
    if (epreuves.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder_open, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Aucune épreuve disponible',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: epreuves.length,
      itemBuilder: (context, index) {
        final epreuve = epreuves[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppColors.primary,
              child: Icon(Icons.description, color: Colors.white),
            ),
            title: Text(
              '${epreuve.matiere} - ${epreuve.session}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${epreuve.niveau} - ${epreuve.filiere}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.download),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Téléchargement de ${epreuve.matiere}...',
                        ),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.visibility),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Aperçu de ${epreuve.matiere}...'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Widget de carte réutilisable
  Widget _buildCard({
    required BuildContext context,
    required String title,
    String? subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: AppColors.primary),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Drawer de navigation
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, authState) {
          final user = authState is Authenticated ? authState.user : null;

          return Column(
            children: [
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: AppColors.primary),
                accountName: Text(
                  user?.role ?? 'Utilisateur',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                accountEmail: Text(
                  user?.email ?? '',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    user?.isEtudiantDelegue == true
                        ? Icons.person_pin
                        : Icons.person,
                    color: AppColors.primary,
                    size: 40,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Accueil'),
                onTap: () {
                  Navigator.pop(context);
                  context.read<ConsultationBloc>().add(
                    const LoadNiveauxRequested(),
                  );
                },
              ),
              if (user?.isEtudiantDelegue == true) ...[
                ListTile(
                  leading: const Icon(Icons.add),
                  title: const Text('Ajouter une épreuve'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddEpreuvePage(),
                      ),
                    );
                  },
                ),
              ],
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  'Déconnexion',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context);
                  context.read<AuthBloc>().add(const LogoutRequested());
                },
              ),
            ],
          );
        },
      ),
    );
  }

  /// Détermine le titre selon l'état
  String _getTitle(ConsultationState state) {
    if (state is ConsultationNiveauxLoaded) return 'Niveaux';
    if (state is ConsultationFilieresLoaded) return 'Filières';
    if (state is ConsultationMatieresLoaded) return 'Matières';
    if (state is ConsultationSessionsLoaded) return 'Sessions';
    if (state is ConsultationEpreuvesLoaded) return 'Épreuves';
    return 'Consultation';
  }

  /// Vérifie si on peut revenir en arrière
  bool _canGoBack(ConsultationState state) {
    return state is ConsultationFilieresLoaded ||
        state is ConsultationMatieresLoaded ||
        state is ConsultationSessionsLoaded ||
        state is ConsultationEpreuvesLoaded;
  }
}
