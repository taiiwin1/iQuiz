//
//  QuizRepository.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/16/26.
//

class QuizRepository {
    static let shared = QuizRepository()
    
    var topics: [QuizTopic] = [
        QuizTopic(
            title: "Mathematics",
            description: "Let's go test your math skils!",
            iconName: "math-icon",
            questions: [
                Question(text: "What is 2 + 2?", answers: ["3", "4", "5", "22"], correctAnswerIndex: 1)
            ]
        ),
        QuizTopic(
            title: "Marvel Super Heroes",
            description: "How well do you think you know the MCU?",
            iconName: "marvel-icon",
            questions: [
                Question(text: "Who is the 'First Avenger'?", answers: ["Iron Man", "Thor", "Captain America", "Hulk"], correctAnswerIndex: 2)
            ]
        ),
        QuizTopic(
            title: "Science",
            description: "Let's take a look at the world of science.",
            iconName: "science-icon",
            questions: [
                Question(text: "What is the chemical symbol for Water?", answers: ["O2", "CO2", "H2O", "NaCl"], correctAnswerIndex: 2)
            ]
        )
    ]
}
