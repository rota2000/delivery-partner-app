// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:delivery_partner_app/core/di/injection.dart' as _i991;
import 'package:delivery_partner_app/features/orders/data/datasources/orders_api.dart'
    as _i112;
import 'package:delivery_partner_app/features/orders/data/datasources/orders_local_datasource.dart'
    as _i134;
import 'package:delivery_partner_app/features/orders/data/datasources/orders_remote_datasource.dart'
    as _i421;
import 'package:delivery_partner_app/features/orders/data/repositories/orders_repository_impl.dart'
    as _i492;
import 'package:delivery_partner_app/features/orders/domain/repositories/orders_repository.dart'
    as _i50;
import 'package:delivery_partner_app/features/orders/domain/services/retry_policy.dart'
    as _i327;
import 'package:delivery_partner_app/features/orders/domain/services/sync_queue.dart'
    as _i803;
import 'package:delivery_partner_app/features/orders/presentation/cubit/orders_cubit.dart'
    as _i969;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.singletonAsync<_i134.OrdersLocalDataSource>(
      () => appModule.localDataSource,
      preResolve: true,
    );
    gh.lazySingleton<_i974.Logger>(() => appModule.logger);
    gh.lazySingleton<_i327.RetryPolicy>(() => appModule.retryPolicy);
    gh.lazySingleton<_i895.Connectivity>(() => appModule.connectivity);
    gh.lazySingleton<_i361.Dio>(() => appModule.dio(gh<_i974.Logger>()));
    gh.lazySingleton<_i112.OrdersApi>(
      () => appModule.ordersApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i421.OrdersRemoteDataSource>(
      () => _i421.OrdersRemoteDataSource(gh<_i112.OrdersApi>()),
    );
    gh.lazySingleton<_i50.OrdersRepository>(
      () => _i492.OrdersRepositoryImpl(
        gh<_i421.OrdersRemoteDataSource>(),
        gh<_i134.OrdersLocalDataSource>(),
      ),
    );
    gh.singleton<_i803.SyncQueue>(
      () => appModule.syncQueue(
        gh<_i50.OrdersRepository>(),
        gh<_i974.Logger>(),
        gh<_i327.RetryPolicy>(),
      ),
    );
    gh.factory<_i969.OrdersCubit>(
      () => _i969.OrdersCubit(
        gh<_i50.OrdersRepository>(),
        gh<_i803.SyncQueue>(),
        gh<_i895.Connectivity>(),
        gh<_i974.Logger>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i991.AppModule {}
