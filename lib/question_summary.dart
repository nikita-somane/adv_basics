import 'package:flutter/material.dart';

class QuestionSummary extends StatelessWidget{
  const QuestionSummary(this.summaryData,{super.key});

  final List<Map<String,Object>> summaryData;

  @override
  Widget build(context){
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          children:
            summaryData.map((data){
              return Row(
                children: [
                  Text(((data['question_index'] as int) +1).toString(),style: TextStyle(
                    color: Color.fromARGB(255, 7, 0, 14),
                    fontWeight: FontWeight.normal,
                  ),),
                  Expanded(
                    child: Column(children: [
                      Text(data['question'] as String,
                      style: TextStyle(
                        color: Color.fromARGB(255, 180, 139, 251),
                        fontWeight: FontWeight.bold,
                      ),
                        textAlign: TextAlign.justify,
                      ),
                      SizedBox(height: 5,),
                      Text(data['user_answer'] as String,style: TextStyle(color: Color.fromARGB(
                          255, 207, 10, 204)),),
                      Text(data['correct_answer'] as String,style: TextStyle(color: Color.fromARGB(
                          255, 92, 150, 255)),),
                    ],),
                  )

                ],
              );
            }).toList(),
        ),
      ),
    );
  }


}