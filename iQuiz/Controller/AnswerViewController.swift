//
//  AnswerViewController.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/17/26.
//

import UIKit

class AnswerViewController: UIViewController {
    
    @IBOutlet weak var feedbackLabel: UILabel!
    @IBOutlet weak var correctAnswerLabel: UILabel!
    @IBOutlet weak var nextButton: UIButton!
    @IBOutlet weak var questionPromptLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        guard let topic = QuizStateManager.shared.currentTopic else { return }
        let currentIndex = QuizStateManager.shared.currentQuestionIndex
        let question = topic.questions[currentIndex]
        let correctAnswer = question.answers[question.correctAnswerIndex]

        questionPromptLabel.text = question.text
        
        correctAnswerLabel.text = "Correct Answer: \(correctAnswer)"
        
        feedbackLabel.text = "Check your results below!"
    }
    

    @IBAction func nextTapped(_ sender: UIButton) {
        let topic = QuizStateManager.shared.currentTopic
        let currentIndex = QuizStateManager.shared.currentQuestionIndex
        
        // Advance the index for the next round
        QuizStateManager.shared.currentQuestionIndex += 1
        
        // Logic Check: Are there more questions?
        if QuizStateManager.shared.currentQuestionIndex < topic?.questions.count ?? 0 {
            performSegue(withIdentifier: "LoopQuestion", sender: self)
        } else {
            performSegue(withIdentifier: "ShowFinished", sender: self)
        }
    }
}
