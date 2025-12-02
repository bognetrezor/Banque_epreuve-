import 'package:equatable/equatable.dart';
import '../../domain/entities/epreuve.dart';
import '../../domain/entities/filiere.dart';
import '../../domain/entities/matiere.dart';
import '../../domain/entities/niveau.dart';
import '../../domain/entities/session.dart';

/// States pour le ConsultationBloc
abstract class ConsultationState extends Equatable {
  const ConsultationState();

  @override
  List<Object?> get props => [];
}

/// État initial
class ConsultationInitial extends ConsultationState {
  const ConsultationInitial();
}

/// État de chargement
class ConsultationLoading extends ConsultationState {
  const ConsultationLoading();
}

/// État affichant les niveaux (niveau 0)
class ConsultationNiveauxLoaded extends ConsultationState {
  final List<Niveau> niveaux;

  const ConsultationNiveauxLoaded(this.niveaux);

  @override
  List<Object?> get props => [niveaux];
}

/// État affichant les filières (niveau 1)
class ConsultationFilieresLoaded extends ConsultationState {
  final List<Filiere> filieres;
  final String niveauNom;

  const ConsultationFilieresLoaded({
    required this.filieres,
    required this.niveauNom,
  });

  @override
  List<Object?> get props => [filieres, niveauNom];
}

/// État affichant les matières (niveau 2)
class ConsultationMatieresLoaded extends ConsultationState {
  final List<Matiere> matieres;
  final String niveauNom;
  final String filiereNom;

  const ConsultationMatieresLoaded({
    required this.matieres,
    required this.niveauNom,
    required this.filiereNom,
  });

  @override
  List<Object?> get props => [matieres, niveauNom, filiereNom];
}

/// État affichant les sessions (niveau 3)
class ConsultationSessionsLoaded extends ConsultationState {
  final List<Session> sessions;
  final String niveauNom;
  final String filiereNom;
  final String matiereNom;

  const ConsultationSessionsLoaded({
    required this.sessions,
    required this.niveauNom,
    required this.filiereNom,
    required this.matiereNom,
  });

  @override
  List<Object?> get props => [sessions, niveauNom, filiereNom, matiereNom];
}

/// État affichant les épreuves (niveau 4)
class ConsultationEpreuvesLoaded extends ConsultationState {
  final List<Epreuve> epreuves;
  final String niveauNom;
  final String filiereNom;
  final String matiereNom;
  final String sessionPeriode;

  const ConsultationEpreuvesLoaded({
    required this.epreuves,
    required this.niveauNom,
    required this.filiereNom,
    required this.matiereNom,
    required this.sessionPeriode,
  });

  @override
  List<Object?> get props =>
      [epreuves, niveauNom, filiereNom, matiereNom, sessionPeriode];
}

/// État affichant les résultats de recherche
class ConsultationSearchLoaded extends ConsultationState {
  final List<Epreuve> epreuves;
  final String query;

  const ConsultationSearchLoaded({
    required this.epreuves,
    required this.query,
  });

  @override
  List<Object?> get props => [epreuves, query];
}

/// État affichant les détails d'une épreuve
class ConsultationEpreuveDetailsLoaded extends ConsultationState {
  final Epreuve epreuve;

  const ConsultationEpreuveDetailsLoaded(this.epreuve);

  @override
  List<Object?> get props => [epreuve];
}

/// État d'erreur
class ConsultationError extends ConsultationState {
  final String message;

  const ConsultationError(this.message);

  @override
  List<Object?> get props => [message];
}
