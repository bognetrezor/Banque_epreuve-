import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/epreuve.dart';
import '../repositories/consultation_repository.dart';

/// Use case pour rechercher des épreuves
class SearchEpreuvesUseCase implements UseCase<List<Epreuve>, SearchEpreuvesParams> {
  final ConsultationRepository repository;

  SearchEpreuvesUseCase(this.repository);

  @override
  Future<Either<Failure, List<Epreuve>>> call(SearchEpreuvesParams params) async {
    return await repository.searchEpreuves(params.query);
  }
}

/// Paramètres pour SearchEpreuvesUseCase
class SearchEpreuvesParams extends Equatable {
  final String query;

  const SearchEpreuvesParams({required this.query});

  @override
  List<Object?> get props => [query];
}
