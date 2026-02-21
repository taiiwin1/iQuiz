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
            description: "Let's go test your math skills!",
            questions: [
                Question(text: "What is 2 + 2?", answer: "2", answers: ["3", "4", "5", "22"])
            ]
        ),
        QuizTopic(
            title: "Marvel Super Heroes",
            description: "How well do you think you know the MCU?",
            questions: [
                Question(text: "Who is the 'First Avenger'?", answer: "3", answers: ["Iron Man", "Thor", "Captain America", "Hulk"])
            ]
        ),
        QuizTopic(
            title: "Science!",
            description: "Let's take a look at the world of science.",
            questions: [
                Question(text: "What is the chemical symbol for Water?", answer: "3", answers: ["O2", "CO2", "H2O", "NaCl"])
            ]
        )
    ]
    
    func updateTopics(with newTopics: [QuizTopic]) {
        self.topics = newTopics
    }
}
