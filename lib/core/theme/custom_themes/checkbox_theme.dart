import 'package:flutter/material.dart';

class TCheckBoxTheme {
  static CheckboxThemeData lightCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    checkColor: WidgetStateProperty.resolveWith((state){
      if(state.contains(WidgetState.selected)){
        return Colors.white;
      }
      return Colors.black;
    }),
    fillColor:  WidgetStateProperty.resolveWith((state){
      if(state.contains(WidgetState.selected)){
        return Colors.blue;
      }
      return Colors.transparent;
    }),
    // checkColor: MaterialStateProperty.all(Colors.white),
    // side: BorderSide(color: Colors.grey, width: 1.5),
  );

  static CheckboxThemeData darkCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    checkColor: WidgetStateProperty.resolveWith((state){
      if(state.contains(WidgetState.selected)){
        return Colors.white;
      }
      return Colors.black;
    }),
    fillColor:  WidgetStateProperty.resolveWith((state){
      if(state.contains(WidgetState.selected)){
        return Colors.blue;
      }
      return Colors.transparent;
    }),
    // checkColor: MaterialStateProperty.all(Colors.white),
    // side: BorderSide(color: Colors.grey, width: 1.5),
  );
}