import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:todo/core/error_handler/failure_model.dart';
import 'package:todo/features/login/data/data_source/login_data_source.dart';
import '../../domain/model/login_model.dart';
import '../request/login_request.dart';

abstract class LoginRepository {
  Future<Either<FailureModel, LoginModel>> execute(LoginRequest request);
}

class LoginRepositoryImplement implements LoginRepository {
  final LoginDataSource _dataSource;

  LoginRepositoryImplement(this._dataSource);


  @override
  Future<Either<FailureModel, LoginModel>> execute(LoginRequest request) async {
    try {
      var response = await _dataSource.login(request: request);

      return Right(response);
    } on DioException catch (error) {
      return Left(FailureModel(message: error.response?.data['message']));
    } catch (e) {
      return Left(
        FailureModel(code: 100, message: "Sorry something went wrong"),
      );
    }
  }
}

