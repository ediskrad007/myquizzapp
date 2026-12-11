import 'package:w9_practice/model/answer.dart';

class Question {
  final int questionId ;
  final String title;
  final List<Answer> possibleAnswers;
  final int goodAnswerId;
  int? playerAnsId ;

   Question({
    required this.questionId ,
    required this.title,
    required this.possibleAnswers,
    required this.goodAnswerId,
    this.playerAnsId
  });
}
