import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_epreuve_by_id_usecase.dart';
import '../../domain/usecases/get_epreuves_usecase.dart';
import '../../domain/usecases/get_filieres_usecase.dart';
import '../../domain/usecases/get_matieres_usecase.dart';
import '../../domain/usecases/get_niveaux_usecase.dart';
import '../../domain/usecases/get_sessions_usecase.dart';
import '../../domain/usecases/search_epreuves_usecase.dart';
import 'consultation_event.dart';
import 'consultation_state.dart';

/// BLoC pour gérer la consultation hiérarchique et la recherche
class ConsultationBloc extends Bloc<ConsultationEvent, ConsultationState> {
  final GetNiveauxUseCase getNiveauxUseCase;
  final GetFilieresUseCase getFilieresUseCase;
  final GetMatieresUseCase getMatieresUseCase;
  final GetSessionsUseCase getSessionsUseCase;
  final GetEpreuvesUseCase getEpreuvesUseCase;
  final SearchEpreuvesUseCase searchEpreuvesUseCase;
  final GetEpreuveByIdUseCase getEpreuveByIdUseCase;

  // Stack de navigation pour gérer le retour en arrière
  final List<ConsultationState> _navigationStack = [];

  // Contexte de navigation actuel
  String? _currentNiveau;
  String? _currentFiliere;
  String? _currentMatiere;
  String? _currentSession;

  ConsultationBloc({
    required this.getNiveauxUseCase,
    required this.getFilieresUseCase,
    required this.getMatieresUseCase,
    required this.getSessionsUseCase,
    required this.getEpreuvesUseCase,
    required this.searchEpreuvesUseCase,
    required this.getEpreuveByIdUseCase,
  }) : super(const ConsultationInitial()) {
    on<LoadNiveauxRequested>(_onLoadNiveauxRequested);
    on<NavigateToFilieresRequested>(_onNavigateToFilieresRequested);
    on<NavigateToMatieresRequested>(_onNavigateToMatieresRequested);
    on<NavigateToSessionsRequested>(_onNavigateToSessionsRequested);
    on<NavigateToEpreuvesRequested>(_onNavigateToEpreuvesRequested);
    on<NavigateBackRequested>(_onNavigateBackRequested);
    on<SearchEpreuvesRequested>(_onSearchEpreuvesRequested);
    on<GetEpreuveDetailsRequested>(_onGetEpreuveDetailsRequested);
  }

  /// Handler pour LoadNiveauxRequested
  Future<void> _onLoadNiveauxRequested(
    LoadNiveauxRequested event,
    Emitter<ConsultationState> emit,
  ) async {
    emit(const ConsultationLoading());

    final result = await getNiveauxUseCase(NoParams());

    result.fold(
      (failure) => emit(ConsultationError(failure.message)),
      (niveaux) {
        _navigationStack.clear();
        _currentNiveau = null;
        _currentFiliere = null;
        _currentMatiere = null;
        _currentSession = null;
        emit(ConsultationNiveauxLoaded(niveaux));
      },
    );
  }

  /// Handler pour NavigateToFilieresRequested
  Future<void> _onNavigateToFilieresRequested(
    NavigateToFilieresRequested event,
    Emitter<ConsultationState> emit,
  ) async {
    // Sauvegarder l'état actuel dans la stack
    _navigationStack.add(state);

    emit(const ConsultationLoading());

    final result = await getFilieresUseCase(
      GetFilieresParams(niveauNom: event.niveauNom),
    );

    result.fold(
      (failure) {
        _navigationStack.removeLast(); // Retirer si échec
        emit(ConsultationError(failure.message));
      },
      (filieres) {
        _currentNiveau = event.niveauNom;
        emit(ConsultationFilieresLoaded(
          filieres: filieres,
          niveauNom: event.niveauNom,
        ));
      },
    );
  }

  /// Handler pour NavigateToMatieresRequested
  Future<void> _onNavigateToMatieresRequested(
    NavigateToMatieresRequested event,
    Emitter<ConsultationState> emit,
  ) async {
    _navigationStack.add(state);
    emit(const ConsultationLoading());

    final result = await getMatieresUseCase(
      GetMatieresParams(filiereNom: event.filiereNom),
    );

    result.fold(
      (failure) {
        _navigationStack.removeLast();
        emit(ConsultationError(failure.message));
      },
      (matieres) {
        _currentFiliere = event.filiereNom;
        emit(ConsultationMatieresLoaded(
          matieres: matieres,
          niveauNom: _currentNiveau!,
          filiereNom: event.filiereNom,
        ));
      },
    );
  }

  /// Handler pour NavigateToSessionsRequested
  Future<void> _onNavigateToSessionsRequested(
    NavigateToSessionsRequested event,
    Emitter<ConsultationState> emit,
  ) async {
    _navigationStack.add(state);
    emit(const ConsultationLoading());

    final result = await getSessionsUseCase(
      GetSessionsParams(matiereNom: event.matiereNom),
    );

    result.fold(
      (failure) {
        _navigationStack.removeLast();
        emit(ConsultationError(failure.message));
      },
      (sessions) {
        _currentMatiere = event.matiereNom;
        emit(ConsultationSessionsLoaded(
          sessions: sessions,
          niveauNom: _currentNiveau!,
          filiereNom: _currentFiliere!,
          matiereNom: event.matiereNom,
        ));
      },
    );
  }

  /// Handler pour NavigateToEpreuvesRequested
  Future<void> _onNavigateToEpreuvesRequested(
    NavigateToEpreuvesRequested event,
    Emitter<ConsultationState> emit,
  ) async {
    _navigationStack.add(state);
    emit(const ConsultationLoading());

    final result = await getEpreuvesUseCase(
      GetEpreuvesParams(sessionPeriode: event.sessionPeriode),
    );

    result.fold(
      (failure) {
        _navigationStack.removeLast();
        emit(ConsultationError(failure.message));
      },
      (epreuves) {
        _currentSession = event.sessionPeriode;
        emit(ConsultationEpreuvesLoaded(
          epreuves: epreuves,
          niveauNom: _currentNiveau!,
          filiereNom: _currentFiliere!,
          matiereNom: _currentMatiere!,
          sessionPeriode: event.sessionPeriode,
        ));
      },
    );
  }

  /// Handler pour NavigateBackRequested
  void _onNavigateBackRequested(
    NavigateBackRequested event,
    Emitter<ConsultationState> emit,
  ) {
    if (_navigationStack.isNotEmpty) {
      final previousState = _navigationStack.removeLast();

      // Mettre à jour le contexte de navigation
      if (previousState is ConsultationNiveauxLoaded) {
        _currentNiveau = null;
        _currentFiliere = null;
        _currentMatiere = null;
        _currentSession = null;
      } else if (previousState is ConsultationFilieresLoaded) {
        _currentNiveau = previousState.niveauNom;
        _currentFiliere = null;
        _currentMatiere = null;
        _currentSession = null;
      } else if (previousState is ConsultationMatieresLoaded) {
        _currentNiveau = previousState.niveauNom;
        _currentFiliere = previousState.filiereNom;
        _currentMatiere = null;
        _currentSession = null;
      } else if (previousState is ConsultationSessionsLoaded) {
        _currentNiveau = previousState.niveauNom;
        _currentFiliere = previousState.filiereNom;
        _currentMatiere = previousState.matiereNom;
        _currentSession = null;
      }

      emit(previousState);
    } else {
      // Si stack vide, retourner aux niveaux
      add(const LoadNiveauxRequested());
    }
  }

  /// Handler pour SearchEpreuvesRequested
  Future<void> _onSearchEpreuvesRequested(
    SearchEpreuvesRequested event,
    Emitter<ConsultationState> emit,
  ) async {
    emit(const ConsultationLoading());

    final result = await searchEpreuvesUseCase(
      SearchEpreuvesParams(query: event.query),
    );

    result.fold(
      (failure) => emit(ConsultationError(failure.message)),
      (epreuves) => emit(ConsultationSearchLoaded(
        epreuves: epreuves,
        query: event.query,
      )),
    );
  }

  /// Handler pour GetEpreuveDetailsRequested
  Future<void> _onGetEpreuveDetailsRequested(
    GetEpreuveDetailsRequested event,
    Emitter<ConsultationState> emit,
  ) async {
    emit(const ConsultationLoading());

    final result = await getEpreuveByIdUseCase(
      GetEpreuveByIdParams(id: event.epreuveId),
    );

    result.fold(
      (failure) => emit(ConsultationError(failure.message)),
      (epreuve) => emit(ConsultationEpreuveDetailsLoaded(epreuve)),
    );
  }
}
