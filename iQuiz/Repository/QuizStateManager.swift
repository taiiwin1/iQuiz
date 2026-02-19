//
//  QuizStateManager.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/17/26.
//

import Foundation

class QuizStateManager {
    static let shared = QuizStateManager()
    
    var currentTopic: QuizTopic?
    var currentQuestionIndex: Int = 0
    var score: Int = 0
    
    func reset() {
        currentQuestionIndex = 0
        score = 0
    }
}
