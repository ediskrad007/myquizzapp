import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';
import 'package:w9_practice/ui/screens/result/result_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  int curScrIndex = 0 ;
  int curQuesIndex = 0 ;
  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      curScrIndex = 1 ;
      curQuesIndex = 0 ;
    });
  }

    void onAnswerSelected(int ansId) {
    // todo: Navigate to the next question
     Question currentQuestion =
      widget.quizService.quiz.questions[curQuesIndex];

   widget.quizService.setAnsplayer(
    currentQuestion.questionId,
    ansId,
  );
    setState(() {
      if(curQuesIndex < widget.quizService.quiz.questions.length-1){
      curQuesIndex++ ;
    }
    else{
    curScrIndex = 2 ;}
    });
    
  }

    void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      curQuesIndex = 0 ;
    curScrIndex = 0 ;
    });
    
  }

  @override
  Widget build(BuildContext context) {
    Widget curScr ;
     if(curScrIndex==0){
      curScr = WelcomeScreen(title: widget.quizService.quiz.title, onStartPresssed: onStartPressed);
     }
     else if (curScrIndex==1){
      curScr = QuestionScreen(onAnswerSelected: onAnswerSelected, question: widget.quizService.quiz.questions[curQuesIndex]);
     }
     else {
      curScr = ResultScreen(onReStartPressed: onReStartPressed, score: widget.quizService.CalScore(), totalQues: widget.quizService.quiz.questions.length);
     }
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: curScr ,
        ),
      ),
    );
  }
}
