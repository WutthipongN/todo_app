import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_app/core/error/failures.dart';
import 'package:todo_app/core/usecases/usecase.dart';
import 'package:todo_app/features/todo/domain/repositories/todo_repository.dart';

class ToggleTodoStatus implements UseCase<void, ToggleTodoStatusParams> {
  final TodoRepository repository;

  ToggleTodoStatus(this.repository);

  @override
  Future<Either<Failure, void>> call(ToggleTodoStatusParams params) async {
    return await repository.toggleTodoStatus(params.id);
  }
}

class ToggleTodoStatusParams extends Equatable {
  final String id;

  const ToggleTodoStatusParams({required this.id});

  @override
  List<Object?> get props => [id];
}
