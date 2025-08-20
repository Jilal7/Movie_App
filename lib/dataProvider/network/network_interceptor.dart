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
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await _ensureMappingLoaded();

    final requestPath = options.path;

    String? matchedFilePath;

    if (_endpointMapping != null) {
      _endpointMapping!.forEach((key, value) {
        if (key.contains('{id}')) {
          // Base path bana lo (id remove karke)
          final basePath = key.replaceAll('{id}', '');
          if (requestPath.startsWith(basePath)) {
            matchedFilePath = value;
          }
        } else if (key == requestPath) {
          matchedFilePath = value;
        }
      });
    }

    if (matchedFilePath != null) {
      final String jsonStr = await rootBundle.loadString(matchedFilePath!);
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
