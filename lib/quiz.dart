
import 'package:adv_basics/question_screen.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/start_screen.dart';
import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/result_screen.dart';

class Quiz extends StatefulWidget{
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz>{
  List<String> selectedAnswers=[];
  var activeScreen='start-screen';

  void switchScreen(){
    setState(() {
      activeScreen=  'question-screen';
    });
  }
  void _restartQuiz() {
    setState(() {
      selectedAnswers = [];
      activeScreen = 'question-screen'; // or 'start-screen' if you want to go back to the start
    });
  }


  void chooseAnswer(String answer){
    selectedAnswers.add(answer);
    if(selectedAnswers.length==questions.length){
      setState(() {
        activeScreen='result-screen';
      });

    }
  }

  @override
   Widget build(context){
    Widget screenWidget = StartScreen(switchScreen);
    if (activeScreen == 'question-screen'){
      screenWidget=QuestionScreen(
          onSelectAnswer: chooseAnswer,
      );
    }
    if(activeScreen=='result-screen'){
      screenWidget= ResultScreen(chosenAnswers: selectedAnswers,onRestart: _restartQuiz,);
    }
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body:Container(
            decoration:const BoxDecoration(
              gradient: LinearGradient(
                colors:[Color.fromARGB(255, 103, 46, 179),
                  Color.fromARGB(255, 116, 26, 165),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),

            ),
            child: screenWidget
        ),
      ),
    );
  }
}