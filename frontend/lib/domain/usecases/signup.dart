import 'package:dartz/dartz.dart';
import 'package:flutter_authentication_system/core/usecases/usecase.dart';
import 'package:flutter_authentication_system/data/models/signup_request_params.dart';
import 'package:flutter_authentication_system/domain/repository/auth.dart';
import 'package:flutter_authentication_system/service_locator.dart';

class SignupUseCase implements Usecase<Either, SignupRequestParams> {
  @override
  Future<Either> call({SignupRequestParams? param}) async {
    return sl<AuthRepo>().signUp(param!);
  }
}
