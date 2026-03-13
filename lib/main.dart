import 'dart:math';

import 'package:flutter/material.dart';
import 'package:sorting_hat/sorting_button.dart';

void main() {
  runApp(SortingHatApp());
}

class SortingHatApp extends StatelessWidget{
  const SortingHatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Chapeu Seletor",
      debugShowCheckedModeBanner: false,
      home: SortingHatScreen(),
    ); //MaterialApp
  }
}


class SortingHatScreen extends StatefulWidget {
  const SortingHatScreen({super.key});

  @override
  State<SortingHatScreen> createState() => _SortingHatScreenState();
}

class _SortingHatScreenState extends State<SortingHatScreen{
  SortingState state = SortingState.idle;
  List<String> houses = ["Grifinória","Sonserina","Lufa-Lufa","Corvinal"]
  String houseSelected="";
  void sortHouse(){
    final random = Random();

    setState((){
       houseSelected = houses[random.nextInt(houses.length)]
    })
   
  }
}

class _SortingHatScreenState extends State<SortingHatScreen> {
  @override
  Widget build(BuildContext context) {
    return Collumn(
      children:[
        SortingButton(state: state, onPressed: onPressed)
      ];
    ),
  }
}
