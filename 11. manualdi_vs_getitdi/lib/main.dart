// // // just to see the differnce no anyhing setup and no wrritten the required files for the following code



//  // 1️⃣ Manual DI

// main_manual.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/datasources/product_local_datasource.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/repositories/product_repository.dart';
import 'presentation/bloc/product_bloc.dart';
import 'presentation/screens/product_screen.dart';

void main() {
  // 🔌 Manual wiring
  final datasource = ProductLocalDatasource();
  final repository = ProductRepositoryImpl(datasource);
  final bloc = ProductBloc(repository);

  runApp(MyApp(bloc: bloc));
}

class MyApp extends StatelessWidget {
  final ProductBloc bloc;

  const MyApp({required this.bloc});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => bloc, // 👈 use manually created bloc
        child: ProductScreen(),
      ),
    );
  }
}

// presentation/screens/product_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/product_bloc.dart';

class ProductScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ProductBloc>();
    bloc.loadProducts(); // just print products

    return Scaffold(
      appBar: AppBar(title: Text("Manual DI Products")),
      body: Center(child: Text("Check console for products")),
    );
  }
}

















// // 2️⃣ GetIt DI

// main_getit.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'injection_container.dart' as di; // GetIt setup
import 'presentation/bloc/product_bloc.dart';
import 'presentation/screens/product_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(); // initialize all dependencies

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => di.sl<ProductBloc>(), // 👈 ask GetIt
        child: ProductScreen(),
      ),
    );
  }
}

// presentation/screens/product_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/product_bloc.dart';

class ProductScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ProductBloc>();
    bloc.loadProducts(); // just print products

    return Scaffold(
      appBar: AppBar(title: Text("GetIt DI Products")),
      body: Center(child: Text("Check console for products")),
    );
  }
}



// injection_container.dart
import 'package:get_it/get_it.dart';
import 'data/datasources/product_local_datasource.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/repositories/product_repository.dart';
import 'presentation/bloc/product_bloc.dart';

final sl = GetIt.instance; // sl = service locator

Future<void> init() async {
  // Bloc
  sl.registerFactory(() => ProductBloc(sl()));

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl()),
  );

  // Datasource
  sl.registerLazySingleton(() => ProductLocalDatasource());
}
