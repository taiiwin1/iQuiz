//
//  ViewController.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/16/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var tableView: UITableView!
    let myRefreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.dataSource = self
        tableView.delegate = self
        
        myRefreshControl.attributedTitle = NSAttributedString(string: "Fetching latest quizzes...")
        myRefreshControl.addTarget(self, action: #selector(self.refreshData(_:)), for: .valueChanged)
        tableView.refreshControl = myRefreshControl
    }
    
    @objc func refreshData(_ sender: Any) {
        let urlString = UserDefaults.standard.string(forKey: "quiz_url") ?? ""
        
        NetworkManager.shared.fetchQuizzes(from: urlString) { result in
            self.myRefreshControl.endRefreshing()
            
            switch result {
            case .success(let newTopics):
                QuizRepository.shared.updateTopics(with: newTopics)
                self.tableView.reloadData()
            case .failure(let error):
                self.showErrorAlert(message: error.localizedDescription)
            }
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return QuizRepository.shared.topics.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "QuizCell", for: indexPath)
        
        let topic = QuizRepository.shared.topics[indexPath.row]
        
        cell.textLabel?.text = topic.title
        cell.detailTextLabel?.text = topic.description
        cell.imageView?.image = UIImage(named: topic.iconName)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedTopic = QuizRepository.shared.topics[indexPath.row]
        
        QuizStateManager.shared.reset()
        QuizStateManager.shared.currentTopic = selectedTopic
        
        performSegue(withIdentifier: "ShowQuestion", sender: self)
        
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    @IBAction func settingsTapped(_ sender: UIBarButtonItem) {
        let alert = UIAlertController(title: "Settings", message: "Enter Quiz URL", preferredStyle: .alert)
        
        alert.addTextField { textField in
            let savedURL = UserDefaults.standard.string(forKey: "quiz_url") ?? "http://tednewardsandbox.site44.com/questions.json"
            textField.text = savedURL
        }
        
        let checkAction = UIAlertAction(title: "Check Now", style: .default) { _ in
            if let urlString = alert.textFields?.first?.text {
                UserDefaults.standard.set(urlString, forKey: "quiz_url")
                self.fetchNewQuizzes(from: urlString)
            }
        }
        
        alert.addAction(checkAction)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        present(alert, animated: true)
    }
    
    func fetchNewQuizzes(from urlString: String) {
        NetworkManager.shared.fetchQuizzes(from: urlString) { result in
            switch result {
            case .success(let newTopics):
                QuizRepository.shared.updateTopics(with: newTopics)
                self.tableView.reloadData()
                
            case .failure(let error):
                self.showErrorAlert(message: error.localizedDescription)
            }
        }
    }
    
    func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Network Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
