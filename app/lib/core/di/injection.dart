import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

import '../../features/orders/data/datasources/orders_api.dart';
import '../../features/orders/data/datasources/orders_local_datasource.dart';
import '../../features/orders/domain/repositories/orders_repository.dart';
import '../../features/orders/domain/services/retry_policy.dart';
import '../../features/orders/domain/services/sync_queue.dart';
import '../network/dio_client.dart';
import 'injection.config.dart';

final sl = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() => sl.init();

@module
abstract class AppModule {
  @lazySingleton
  Logger get logger => Logger(printer: SimplePrinter());

  @lazySingleton
  Dio dio(Logger logger) => createDioClient(logger: logger);

  @lazySingleton
  OrdersApi ordersApi(Dio dio) => OrdersApi(dio);

  @preResolve
  @singleton
  Future<OrdersLocalDataSource> get localDataSource =>
      OrdersLocalDataSource.open();

  @lazySingleton
  RetryPolicy get retryPolicy => RetryPolicy();

  @singleton
  SyncQueue syncQueue(
    OrdersRepository repository,
    Logger logger,
    RetryPolicy retryPolicy,
  ) => SyncQueue(
    repository: repository,
    logger: logger,
    retryPolicy: retryPolicy,
  );

  @lazySingleton
  Connectivity get connectivity => Connectivity();
}
