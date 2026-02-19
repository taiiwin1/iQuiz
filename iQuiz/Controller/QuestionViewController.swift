//
//  QuestionViewController.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/17/26.
//

import UIKit

class QuestionViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var answerTableView: UITableView!
    @IBOutlet weak var submitButton: UIButton!
    
    var selectedAnswerIndex: Int?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        answerTableView.dataSource = self
        answerTableView.delegate = self
        
        let topic = QuizStateManager.shared.currentTopic
        let question = topic?.questions[QuizStateManager.shared.currentQuestionIndex]
        
        questionLabel.text = question?.text
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return QuizStateManager.shared.currentTopic?.questions[QuizStateManager.shared.currentQuestionIndex].answers.count ?? 0
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AnswerCell") ?? UITableViewCell(style: .default, reuseIdentifier: "AnswerCell")
        let answer = QuizStateManager.shared.currentTopic?.questions[QuizStateManager.shared.currentQuestionIndex].answers[indexPath.row]
        cell.textLabel?.text = answer
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedAnswerIndex = indexPath.row
    }

    
    @IBAction func submitTapped(_ sender: UIButton) {
        guard let selected = selectedAnswerIndex else { return }
        
        let question = QuizStateManager.shared.currentTopic?.questions[QuizStateManager.shared.currentQuestionIndex]
        
        if selected == question?.correctAnswerIndex {
            QuizStateManager.shared.score += 1
        }
        
        performSegue(withIdentifier: "ShowAnswer", sender: self)
    }
}
