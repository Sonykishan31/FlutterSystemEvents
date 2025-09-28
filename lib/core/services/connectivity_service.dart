import 'package:connectivity_plus/connectivity_plus.dart';


abstract class ConnectivityService {
  Stream<List<ConnectivityResult>> get onConnectivityChanged;
  Future<List<ConnectivityResult>> checkConnectivity();
}


class ConnectivityServiceImpl implements ConnectivityService {
  final Connectivity _connectivity = Connectivity();


  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged => _connectivity.onConnectivityChanged;


  @override
  Future<List<ConnectivityResult>> checkConnectivity() => _connectivity.checkConnectivity();
}