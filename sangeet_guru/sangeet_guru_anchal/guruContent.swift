//
//  guruContent.swift
//  sangeet_guru_anchal
//
//  Created by Super Charge 1 on 09/12/26.
//
import Foundation


//read from a JSON file
struct GuruAnswer: Codable {
    let category: String
    let question: String
    let headline: String
    let bodyLines: [String]
    let followUpQuestions: [String]
    let keywords: [String]
}

//One bubble in chat: what the user asked, or guru answered.
struct ChatMessage: Identifiable {
    let id = UUID()
    let isFromUser: Bool
    let headline: String
    let bodyLines: [String]
    let followUpQuestions: [String]
}

struct GuruContent {

    // All the answers
    static let allAnswers: [GuruAnswer] = readAnswersFromFile()

    private static func readAnswersFromFile() -> [GuruAnswer] {
      //app's packaged folder
        guard let fileURL = Bundle.main.url(forResource: "guru_content", withExtension: "json") else {
            print("guru_content.json not found. ")
            return []
        }

        //If anything goes wrong
        do {
            let fileData = try Data(contentsOf: fileURL)
            return try JSONDecoder().decode([GuruAnswer].self, from: fileData)
        } catch {
            print("guru_content.json has a problem:", error)
            return []
        }
    }

    // The questions to show on the home screen for one tab, e.g. "Basics"
    static func questions(inCategory categoryName: String) -> [String] {
        var questions: [String] = []
        for answer in allAnswers {
            if answer.category == categoryName {
                questions.append(answer.question)
            }
        }
        return questions
    }

    // Finds the answer for a tapped or typed question.
    static func answer(forQuestion questionText: String) -> GuruAnswer {
        let typedText = questionText.lowercased()

        // Step 1: is it exactly one of our questions?
        for answer in allAnswers {
            if answer.question.lowercased() == typedText {
                return answer
            }
        }

        // Step 2: contain a keyword?
        var bestAnswer: GuruAnswer? = nil
        var bestKeywordLength = 0
        for answer in allAnswers {
            for keyword in answer.keywords {
                if typedText.contains(keyword) && keyword.count > bestKeywordLength {
                    bestAnswer = answer
                    bestKeywordLength = keyword.count
                }
            }
        }
        if let foundAnswer = bestAnswer {
            return foundAnswer
        }

        // Step 3: nothing matched, so say so politely.
        return GuruAnswer(
            category: "Basics",
            question: questionText,
            headline: "I don't have an answer for that yet.",
            bodyLines: ["Try one of the questions below, or ask your teacher."],
            followUpQuestions: ["What is Sa?", "What is a raag?"],
            keywords: []
        )
    }
}
