import 'package:flutter/cupertino.dart';

class CounterProvider extends ChangeNotifier{
  int _count = 0;
  List<Map<String, dynamic>> _mData = [];

  ///0.Solve the problem
  ///1.List<Map>
  ///add
  ///update
  ///delete
  ///get
  ///
  ///2.Database notes app with Provider (Task)
  int getCount() => _count;

  ///actions (data changes)
  void increment(){
    _count++;
    notifyListeners();
  }

}