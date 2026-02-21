//
//  QuizTopic.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/16/26.
//

import Foundation

struct QuizTopic: Codable {
    let title: String
    let description: String
    let questions: [Question]
    
    var iconName: String {
        switch title {
        case "Mathematics": return "math-icon"
        case "Marvel Super Heroes": return "marvel-icon"
        case "Science!": return "science-icon"
        default: return "default-icon"
        }
    }
    
    enum CodingKeys: String, CodingKey {
        case title
        case description = "desc"
        case questions
    }
}

struct Question: Codable {
    let text: String
    let answer: String
    let answers: [String]
    
    var correctAnswerIndex: Int {
        return (Int(answer) ?? 1) - 1
    }
}
