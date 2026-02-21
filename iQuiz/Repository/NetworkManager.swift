//
//  NetworkManager.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/20/26.
//
import Foundation

class NetworkManager {
    static let shared = NetworkManager()
    
    func fetchQuizzes(from urlString: String, completion: @escaping (Result<[QuizTopic], Error>) -> Void) {
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0, userInfo: nil)))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                DispatchQueue.main.async { completion(.failure(error)) }
                return
            }
            
            guard let data = data else { return }
            
            do {
                let decodedTopics = try JSONDecoder().decode([QuizTopic].self, from: data)
                DispatchQueue.main.async {
                    completion(.success(decodedTopics))
                }
            } catch {
                DispatchQueue.main.async { completion(.failure(error)) }
            }
        }
        
        task.resume()
    }
}
