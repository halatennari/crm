import 'package:dio/dio.dart';

Dio createDio() => Dio(BaseOptions(baseUrl: 'http://localhost:8000/api'));