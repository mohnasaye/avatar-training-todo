
import 'package:dartz/dartz.dart';
import 'package:todo/core/error_handler/failure_model.dart';

abstract class BaseInputOutputUsecase<In,Out> {
  Future<Either<FailureModel, Out>> execute(In request);
}

abstract class BaseOutputUsecase<Out> {
    Future<Either<FailureModel, Out>> execute();
}