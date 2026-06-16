import 'package:clean_arch_v2/core/database/cache/cache_helper.dart';
import 'package:clean_arch_v2/core/utils/service_locator.dart';
import 'package:clean_arch_v2/features/user/presentation/cubit/user_cubit.dart';
import 'package:clean_arch_v2/features/user/presentation/screens/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  CacheHelper().init();
  init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => UserCubit()..eitherFailureOrUser(1),
        child: const UserScreen(),
      ),
    );
  }
}
