import 'package:w9_practice/model/answer.dart';

import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 =  Question(
      questionId: 1,
      title: "Who is the best teacher?",
      possibleAnswers: [
        Answer(id: 1, text: 'Ronan Ogero'),
        Answer(id:2 , text: 'Hongly Ogero'),
        Answer(id: 3, text: 'Lengsiv Ogero'),
      ],
     goodAnswerId: 1 ,
    );
    Question q2 = Question(
      questionId: 2,
      title: "Which color is the best?",
      possibleAnswers: [
        Answer(id: 1, text: 'blue'),
        Answer(id: 2, text: 'red'),
        Answer(id: 3, text: 'green'),
      ],
      goodAnswerId: 2,
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }
  void setAnsplayer(int quesId, int asnId){
    Question question  = quiz.questions.firstWhere((q)=> q.questionId == quesId 

    );
    question.playerAnsId = asnId ;    
  }
  int CalScore(){
    int score = 0 ;
    for(Question question in quiz.questions){
      if(question.playerAnsId == question.goodAnswerId ){
      score++ ;
      }
    }
    return score ;
  }
  void resetPlayerAnswers() {
  for (Question question in quiz.questions) {
    question.playerAnsId = null;
  }
}
}
