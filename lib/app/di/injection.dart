import 'package:fayton_design/data/repository/auth_repository.dart';
import 'package:fayton_design/data/service/api/api_service.dart';
import 'package:fayton_design/data/service/storage/token_storage.dart';
import 'package:fayton_design/presentation/ui/login/cubit/login_cubit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt
    ..registerLazySingleton(() => const FlutterSecureStorage())
    ..registerLazySingleton(() => TokenStorage(getIt()))
    ..registerLazySingleton(() => ApiService(getIt()))
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(getIt(), getIt()),
    )
    ..registerFactory(() => LoginCubit(getIt()));
}
