import 'package:equatable/equatable.dart';

/// Events pour le ConsultationBloc
abstract class ConsultationEvent extends Equatable {
  const ConsultationEvent();

  @override
  List<Object?> get props => [];
}

/// Event pour charger les niveaux (niveau 0 de navigation)
class LoadNiveauxRequested extends ConsultationEvent {
  const LoadNiveauxRequested();
}

/// Event pour naviguer vers les filières d'un niveau
class NavigateToFilieresRequested extends ConsultationEvent {
  final String niveauNom;

  const NavigateToFilieresRequested(this.niveauNom);

  @override
  List<Object?> get props => [niveauNom];
}

/// Event pour naviguer vers les matières d'une filière
class NavigateToMatieresRequested extends ConsultationEvent {
  final String filiereNom;

  const NavigateToMatieresRequested(this.filiereNom);

  @override
  List<Object?> get props => [filiereNom];
}

/// Event pour naviguer vers les sessions d'une matière
class NavigateToSessionsRequested extends ConsultationEvent {
  final String matiereNom;

  const NavigateToSessionsRequested(this.matiereNom);

  @override
  List<Object?> get props => [matiereNom];
}

/// Event pour naviguer vers les épreuves d'une session
class NavigateToEpreuvesRequested extends ConsultationEvent {
  final String sessionPeriode;

  const NavigateToEpreuvesRequested(this.sessionPeriode);

  @override
  List<Object?> get props => [sessionPeriode];
}

/// Event pour revenir en arrière dans la navigation
class NavigateBackRequested extends ConsultationEvent {
  const NavigateBackRequested();
}

/// Event pour rechercher des épreuves
class SearchEpreuvesRequested extends ConsultationEvent {
  final String query;

  const SearchEpreuvesRequested(this.query);

  @override
  List<Object?> get props => [query];
}

/// Event pour récupérer les détails d'une épreuve
class GetEpreuveDetailsRequested extends ConsultationEvent {
  final String epreuveId;

  const GetEpreuveDetailsRequested(this.epreuveId);

  @override
  List<Object?> get props => [epreuveId];
}
