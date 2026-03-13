import 'package:flutter/material.dart';
import 'package:sorting_hat/hogwarts_logo.dart';

class HogwartsHeader extends StatelessWidget{
  const HogwartsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HogwartsLogo(),
        Text("e o chapeu seletor",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold
        )
        )
      ],
    );
  }
}

