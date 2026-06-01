import 'package:flutter/material.dart';


class MyBackGround extends StatelessWidget {
   const MyBackGround( {required this.color1, required this.color2, super.key});

  final Color color1;
  final Color color2;

  @override 
  Widget build(BuildContext  context) {
     return Container(
          decoration:  BoxDecoration(
            gradient: LinearGradient(
              colors: [color1, Colors.black12],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
         );
        
  } 
}