import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo/core/local/shared_prefs.dart';
import 'package:todo/core/network/dio_interceptor.dart';

final instance = GetIt.instance;

Future<void> initModule() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  if (!instance.isRegistered<SharedPreferences>()) {
    instance.registerLazySingleton<SharedPreferences>(() => prefs);
  }

  if (!instance.isRegistered<SharedPrefs>()) {
    instance.registerLazySingleton<SharedPrefs>(() => instance());
  }

  if (!instance.isRegistered<DioFactory>()) {
    instance.registerLazySingleton<DioFactory>(() => DioFactory());
  }

  if (!instance.isRegistered<Dio>()) {
    final Dio dio = await instance<DioFactory>().getDio();

    instance.registerLazySingleton<Dio>(() => dio);
  }
}
