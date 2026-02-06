import 'package:equatable/equatable.dart';

/// Base class for all failures
abstract class Failure extends Equatable {
  const Failure();

  @override
  List<Object?> get props => [];
}

/// Server failure
class ServerFailure extends Failure {
  final String message;

  const ServerFailure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Cache failure
class CacheFailure extends Failure {
  final String message;

  const CacheFailure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Network failure
class NetworkFailure extends Failure {
  final String message;

  const NetworkFailure(this.message);

  @override
  List<Object?> get props => [message];
}

/// General failure
class GeneralFailure extends Failure {
  final String message;

  const GeneralFailure(this.message);

  @override
  List<Object?> get props => [message];
}

