import 'package:mysivi_ai/src/core/network/client/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'network_client_provider.g.dart';

@riverpod
DioClient networkClient(Ref ref){
  return DioClient();
}