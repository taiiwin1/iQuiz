//
//  FinishedViewController.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/17/26.
//

import UIKit

class FinishedViewController: UIViewController {
    
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var nextButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let score = QuizStateManager.shared.score
        let total = QuizStateManager.shared.currentTopic?.questions.count ?? 0
        
        scoreLabel.text = "You got \(score) out of \(total) correct!"
        
        if score == total {
            statusLabel.text = "Perfect!"
        } else if score > (total / 2) {
            statusLabel.text = "Almost!"
        } else {
            statusLabel.text = "Keep practicing!"
        }
    }
    

    @IBAction func finishTapped(_ sender: UIButton) {
        self.navigationController?.popToRootViewController(animated: true)
    }
}
