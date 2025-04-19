import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

TextStyle mTextStyle11(
{
  Color textColor=Colors.blue,
  FontWeight fontWeight = FontWeight.w500,   //here we have to give some default value so that we can change it after...
}
){
  return TextStyle(
  fontSize: 11,
    color: textColor,
  );
}

TextStyle mTextStyle21(
){
  return TextStyle(
    fontSize: 21,
  );
}