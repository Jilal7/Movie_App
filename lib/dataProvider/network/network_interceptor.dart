import 'package:dio/dio.dart';
import 'package:task11/helper/constant/constants_resource.dart';

class NetworkInterceptor extends Interceptor {
  static const String apiKey = ConstantResources.TMDB_API_KEY;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.queryParameters["api_key"] = apiKey;

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    super.onError(err, handler);
  }
}
