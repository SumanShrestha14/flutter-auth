import 'package:flutter_authentication_system/core/network/dio_client.dart';
import 'package:flutter_authentication_system/core/usecases/usecase.dart';
import 'package:flutter_authentication_system/data/repository/auth_impl.dart';
import 'package:flutter_authentication_system/data/sources/auth_api_service.dart';
import 'package:flutter_authentication_system/domain/repository/auth.dart';
import 'package:flutter_authentication_system/domain/usecases/signup.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void setupServiceLocator() {
  sl.registerSingleton<DioClient>(DioClient());

  // services
  sl.registerSingleton<AuthApiService>(AuthApiServiceImpl());

  // Repository
  sl.registerSingleton<AuthRepo>(AuthRepoImpl());
  // Usecase
  sl.registerSingleton<SignupUseCase>(SignupUseCase());
}
