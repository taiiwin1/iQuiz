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
        
        let didLoadLocal = QuizRepository.shared.loadFromDisk()
        if didLoadLocal {
            print("Loaded data from local storage.")
            self.tableView.reloadData()
        }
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
                if !QuizRepository.shared.topics.isEmpty {
                    let toast = UIAlertController(title: "Offline Mode",
                                                  message: "Unable to reach server. Using last saved data.",
                                                  preferredStyle: .actionSheet)
                    self.present(toast, animated: true)
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        toast.dismiss(animated: true)
                    }
                } else {
                    self.showErrorAlert(message: error.localizedDescription)
                }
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
        guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
            return
        }
        if UIApplication.shared.canOpenURL(settingsUrl) {
            UIApplication.shared.open(settingsUrl, completionHandler: { (success) in
                print("Settings opened: \(success)")
            })
        }
    }
    
    func fetchNewQuizzes(from urlString: String) {
        NetworkManager.shared.fetchQuizzes(from: urlString) { result in
            switch result {
            case .success(let newTopics):
                QuizRepository.shared.updateTopics(with: newTopics)
                self.tableView.reloadData()
                
            case .failure(let error):
                if QuizRepository.shared.topics.isEmpty {
                    self.showErrorAlert(message: "No internet and no local data found.")
                } else {
                    print("Network failed, but local data is available: \(error.localizedDescription)")
                }
            }
        }
    }
    
    func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Network Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
