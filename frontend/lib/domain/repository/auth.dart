import 'package:dartz/dartz.dart';
import 'package:flutter_authentication_system/data/models/signup_request_params.dart';

abstract class AuthRepo {
  Future<Either> signUp(SignupRequestParams signReqParams);
}
