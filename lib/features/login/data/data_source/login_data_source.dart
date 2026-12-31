import 'package:dio/dio.dart';
import 'package:todo/constants/request_constants/request_constants.dart';
import 'package:todo/constants/request_constants/request_constants_endpoints.dart';
import 'package:todo/features/login/data/request/login_request.dart';
import 'package:todo/features/login/domain/model/login_model.dart';

abstract class LoginDataSource {
  Future<LoginModel> login({required LoginRequest request});
}

class LoginDataSourceImplement implements LoginDataSource {
  final Dio _dio;

  LoginDataSourceImplement(this._dio);

  @override
  Future<LoginModel> login({required LoginRequest request}) async {

    var response = await _dio.post(
      RequestConstantsEndpoints.login,
      data: {
        RequestConstants.mobile: request.mobile,
        RequestConstants.password: request.password,
      },
    );
    return LoginModel.fromJson(response.data);
  }
}
