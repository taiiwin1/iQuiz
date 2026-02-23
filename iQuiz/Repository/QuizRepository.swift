//
//  QuizRepository.swift
//  iQuiz
//
//  Created by Tai Nguyen on 2/16/26.
//

import Foundation

class QuizRepository {
    static let shared = QuizRepository()
    
    var topics: [QuizTopic] = [
        QuizTopic(
            title: "Mathematics",
            description: "Let's go test your math skills!",
            questions: [
                Question(text: "What is 2 + 2?", answer: "2", answers: ["3", "4", "5", "22"])
            ]
        ),
        QuizTopic(
            title: "Marvel Super Heroes",
            description: "How well do you think you know the MCU?",
            questions: [
                Question(text: "Who is the 'First Avenger'?", answer: "3", answers: ["Iron Man", "Thor", "Captain America", "Hulk"])
            ]
        ),
        QuizTopic(
            title: "Science!",
            description: "Let's take a look at the world of science.",
            questions: [
                Question(text: "What is the chemical symbol for Water?", answer: "3", answers: ["O2", "CO2", "H2O", "NaCl"])
            ]
        )
    ]
    
    private var localFileURL: URL {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return documents.appendingPathComponent("quizzes.json")
    }
    
    func saveToDisk() {
        do {
            let data = try JSONEncoder().encode(topics)
            try data.write(to: localFileURL)
            print("Successfully saved to disk.")
        } catch {
            print("Failed to save to disk: \(error)")
        }
    }

    func loadFromDisk() -> Bool {
        guard FileManager.default.fileExists(atPath: localFileURL.path) else { return false }
        
        do {
            let data = try Data(contentsOf: localFileURL)
            let decodedTopics = try JSONDecoder().decode([QuizTopic].self, from: data)
            self.topics = decodedTopics
            return true
        } catch {
            print("Failed to load from disk: \(error)")
            return false
        }
    }
    
    func updateTopics(with newTopics: [QuizTopic]) {
        self.topics = newTopics
        self.saveToDisk()
    }
}
