
//manages the network connectivity status and provides methods to check and handle connectivity changes
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../popups/loaders.dart';

class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;

//   initialise the network manager ans setup a stream to connectivity check the connection status.

@override
  void onInit(){
  super.onInit();
  _connectivitySubscription = _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
}

// update the connection status on changes in the connectivity and show a relevant popup for no internet conncetion
Future<void> _updateConnectionStatus(ConnectivityResult result) async{
  _updateConnectionStatus.value =result;
  if(_connectionStatus.value == ConnectivityResult.none){
    TLoaders.warningSnackBar(title:'No Internet Connection');
  }
}

// check internet connection status
// return true if connected , false other wise
Future <bool> isConnected() async{
  try{
    final result = await _connectivity.checkConnectivity();
    if(result == ConnectivityResult. none){
      return false;
    }else{
      return true;
    }
  }on PlatformException catch(_){
    return false;
  }
}

// dispose or close the active connectivity stream
@override
  void onClose() {
    super.onClose();
    _connectivitySubscription.cancel();
  }
}

extension on Future<void> Function(ConnectivityResult result) {
  set value(ConnectivityResult value) {}
}