//
//  QuizRepository.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/16/26.
//

class QuizRepository {
    static let shared = QuizRepository()
    
    var topics: [QuizTopic] = [
        QuizTopic(title: "Mathematics", description: "Let's go test your math skils!", iconName: "math-icon"),
        QuizTopic(title: "Marvel Super Heroes", description: "How well do you think you know the MCU?", iconName: "marvel-icon"),
        QuizTopic(title: "Science", description: "Let's take a look at the world of science.", iconName: "science-icon")
    ]
}
