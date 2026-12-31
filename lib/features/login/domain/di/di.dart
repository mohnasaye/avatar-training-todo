import 'package:dio/dio.dart';
import 'package:todo/core/di/di.dart';
import 'package:todo/features/login/data/data_source/login_data_source.dart';
import 'package:todo/features/login/data/repository/login_repository.dart';
import 'package:todo/features/login/domain/usecase/login_usecase.dart';

void initLoginRequest() {
  if (!instance.isRegistered<LoginDataSource>()) {
    instance.registerLazySingleton<LoginDataSource>(
      () => LoginDataSourceImplement(instance<Dio>()),
    );
  }

  if (!instance.isRegistered<LoginRepository>()) {
    instance.registerLazySingleton<LoginRepository>(
      () => LoginRepositoryImplement(instance<LoginDataSource>()),
    );
  }

  if (!instance.isRegistered<LoginUsecase>()) {
    instance.registerLazySingleton<LoginUsecase>(
      () => LoginUsecase(instance<LoginRepository>()),
    );
  }
}

void disposeLoginRequest() {
  if (instance.isRegistered<LoginRepository>()) {
    instance.unregister<LoginDataSource>();
  }
    if (instance.isRegistered<LoginRepository>()) {
    instance.unregister<LoginRepository>();
  }

  if (instance.isRegistered<LoginUsecase>()) {
    instance.unregister<LoginUsecase>();
  }
}


// void initLogin(){

// }

// void disposeLogin(){

// }