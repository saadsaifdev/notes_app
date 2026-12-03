import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    debugPrint('${bloc.runtimeType} $change');
  }
             
  @override
void onCreate(BlocBase<dynamic> bloc) {
  super.onCreate(bloc);
  debugPrint('onCreate -- ${bloc.runtimeType}');
}

@override
void onClose(BlocBase<dynamic> bloc) {
  super.onClose(bloc);
  debugPrint('onClose -- ${bloc.runtimeType}');
}
}