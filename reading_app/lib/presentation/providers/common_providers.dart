import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reading_app/data/datasources/remote/dio_client.dart';

final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient();
});
