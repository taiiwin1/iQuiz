//
//  QuizTopic.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/16/26.
//

import Foundation

struct QuizTopic {
    let title: String
    let description: String
    let iconName: String
    let questions: [Question]
}

struct Question {
    let text: String
    let answers: [String]
    let correctAnswerIndex: Int
}
