import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_authentication_system/core/constants/api_urls.dart';
import 'package:flutter_authentication_system/core/network/dio_client.dart';
import 'package:flutter_authentication_system/data/models/signup_request_params.dart';
import 'package:flutter_authentication_system/service_locator.dart';

abstract class AuthApiService {
  Future<Either> signUp(SignupRequestParams signReqParams);
}

class AuthApiServiceImpl extends AuthApiService {
  @override
  Future<Either> signUp(SignupRequestParams signReqParams) async {
    try {
      var res = await sl<DioClient>().post(
        ApiUrls.registerURL,
        data: signReqParams.toMap(),
      );
      return Right(res);
    } on DioException catch (e) {
      return Left(e.response!.data['message']);
    }
  }
}
