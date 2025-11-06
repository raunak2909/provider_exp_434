import 'package:flutter/cupertino.dart';

class ListProvider extends ChangeNotifier{

  List<Map<String, dynamic>> _mData = [];

  List<Map<String, dynamic>> getData() => _mData;

  ///actions
  void addData({required Map<String, dynamic> newData}){
    _mData.add(newData);
    notifyListeners();
  }

  void updateData({required Map<String, dynamic> updatedData, required int index}){
    _mData[index] = updatedData;
    notifyListeners();
  }

  void deleteData({required int index}){
    _mData.removeAt(index);
    notifyListeners();
  }

}