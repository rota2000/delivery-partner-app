import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:logger/logger.dart';
import 'package:path_provider/path_provider.dart';

import 'core/di/injection.dart';
import 'features/orders/presentation/cubit/orders_cubit.dart';
import 'features/orders/presentation/pages/orders_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final docsDir = await getApplicationDocumentsDirectory();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(docsDir.path),
  );
  await Hive.initFlutter();
  await configureDependencies();

  // Crash reporter hook: forward Level.error events to Crashlytics/Sentry here.
  Logger.addLogListener((event) {
    if (event.level == Level.error && event.error != null) {
      // CrashReporter.recordError(event.error, event.stackTrace);
    }
  });

  runApp(const DeliveryPartnerApp());
}

class DeliveryPartnerApp extends StatelessWidget {
  const DeliveryPartnerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Delivery Partner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => sl<OrdersCubit>()..initialize(),
        child: const OrdersPage(),
      ),
    );
  }
}
