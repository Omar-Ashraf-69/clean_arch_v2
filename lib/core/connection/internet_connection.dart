import 'package:data_connection_checker_tv/data_connection_checker.dart';

abstract class Conneciton {
  Future<bool> get isConnected;
}

class NetworkInfo extends Conneciton {
  final DataConnectionChecker networkConection;

  NetworkInfo({required this.networkConection});
  @override
  Future<bool> get isConnected => Future.value(networkConection.hasConnection);
}


