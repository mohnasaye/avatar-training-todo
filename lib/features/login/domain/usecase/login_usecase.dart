import 'package:dartz/dartz.dart';
import 'package:todo/core/error_handler/failure_model.dart';
import 'package:todo/features/login/data/repository/login_repository.dart';
import 'package:todo/features/login/data/request/login_request.dart';
import 'package:todo/features/login/domain/model/login_model.dart';
import '../../../../core/usecase/base_use_case.dart';

class LoginUsecase implements BaseInputOutputUsecase<LoginRequest, LoginModel> {
  final LoginRepository _repository;

  LoginUsecase(this._repository);

  @override
  Future<Either<FailureModel, LoginModel>> execute(LoginRequest request) async {
    return await _repository.execute(request);
  }
}
