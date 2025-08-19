import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:dio/dio.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';

class NetworkInterceptor extends Interceptor {
  Map<String, dynamic>? _endpointMapping;

  NetworkInterceptor() {
    _loadResponseLocator();
  }

  Future<void> _loadResponseLocator() async {
    final String jsonStr = await rootBundle.loadString(
      'assets/json/response_locator.json',
    );
    _endpointMapping = json.decode(jsonStr);
  }

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await _ensureMappingLoaded();

    final path = options.path;
    if (_endpointMapping != null && _endpointMapping!.containsKey(path)) {
      final mockFilePath = _endpointMapping![path];
      final String jsonStr = await rootBundle.loadString(mockFilePath);
      final jsonResponse = json.decode(jsonStr);

      return handler.resolve(
        Response(
          requestOptions: options,
          data: jsonResponse,
          statusCode: DimensionsResources.INT_200,
        ),
      );
    }

    return super.onRequest(options, handler);
  }

  Future<void> _ensureMappingLoaded() async {
    if (_endpointMapping == null) {
      await _loadResponseLocator();
    }
  }
}
