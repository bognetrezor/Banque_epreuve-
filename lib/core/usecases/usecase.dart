import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../error/failures.dart';

/// Interface générique pour tous les use cases
/// Type = type de retour
/// Params = paramètres d'entrée
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// Classe utilisée quand un use case n'a pas de paramètres
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
