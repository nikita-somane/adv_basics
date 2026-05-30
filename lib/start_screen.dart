
import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget{
  const StartScreen(this.startQuiz,{super.key});

  final void Function() startQuiz;
  @override
  Widget build(context){
    return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
    children:[
      Image.asset('assets/images/quiz_logo.png',
      width: 300,

      ),
      const SizedBox(height: 10,),
      const Text('Learn Flutter the fun way!',
        style: TextStyle(
          color: Color.fromARGB(255, 207, 180, 244),
        fontSize: 24,
        ),
      ),
      const SizedBox(height: 30),
      OutlinedButton.icon(
        onPressed:startQuiz,
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
        ),
        icon: const Icon(Icons.arrow_right_alt),
          label:const Text(
              'Start a Quiz'
          ),
      ),
        ]
    ),
    );
  }
}