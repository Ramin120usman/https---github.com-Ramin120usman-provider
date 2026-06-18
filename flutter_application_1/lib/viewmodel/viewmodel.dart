import 'package:flutter/material.dart';

class colorprovider extends ChangeNotifier{
  Color _circlecolor=Colors.black;
  Color get circlecolor=>_circlecolor;

  void changecolor(){
    if(_circlecolor==Colors.black){
      _circlecolor=Colors.red;
    }else if(_circlecolor==Colors.red){
      _circlecolor=Colors.amber;
    }
    else{
      _circlecolor=Colors.black;
    }
    notifyListeners();
  }
}