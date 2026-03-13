import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/model/food_model.dart';

class FoodProvider  extends ChangeNotifier{
  List<FoodModel>_foods=[];
  List<FoodModel>get foods => _foods;
  
}