import 'package:dartz/dartz.dart';
import 'package:flutter_authentication_system/data/models/signup_request_params.dart';
import 'package:flutter_authentication_system/data/sources/auth_api_service.dart';
import 'package:flutter_authentication_system/domain/repository/auth.dart';
import 'package:flutter_authentication_system/service_locator.dart';

class AuthRepoImpl extends AuthRepo {
  @override
  Future<Either> signUp(SignupRequestParams signReqParams) async {
    return sl<AuthApiService>().signUp(signReqParams);
  }
}
