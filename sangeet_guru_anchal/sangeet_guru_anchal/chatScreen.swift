//
//  chatScreen.swift
//  sangeet_guru_anchal
//
//  Created by Super Charge 1 on 09/12/26.
//
import SwiftUI
import UIKit

// Screen 2: the conversation. Your question, the guru's answer, Copy, and "Explore next".
struct ChatScreen: View {
    let messages: [ChatMessage]
    let isWaitingForAnswer: Bool

    // A function given to us by SangeetGuruView.
    // We call it when the user taps a question under "Explore next".
    let onQuestionTapped: (String) -> Void

    var body: some View {
        // ScrollViewReader lets us scroll down to the newest message by itself.
        ScrollViewReader { scrollProxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {

                    ForEach(messages) { message in
                        if message.isFromUser {
                            userBubble(message)
                        } else {
                            answerBubble(message)
                        }
                    }

                    if isWaitingForAnswer {
                        Text("…")
                            .font(.title2)
                            .foregroundColor(GuruTheme.secondaryText)
                    }

                    // An invisible spot at the very end. We scroll down to it.
                    Color.clear
                        .frame(height: 1)
                        .id("end-of-chat")
                }
                .padding(24)
            }
            .onChange(of: messages.count) { _, _ in
                scrollProxy.scrollTo("end-of-chat")
            }
        }
    }

    // What the user asked: a maroon bubble on the right.
    private func userBubble(_ message: ChatMessage) -> some View {
        HStack {
            Spacer()
            Text(message.bodyLines.joined(separator: "\n"))
                .foregroundColor(.white)
                .padding(16)
                .background(RoundedRectangle(cornerRadius: 22).fill(GuruTheme.maroon))
        }
    }

    // What the guru answered: a tan bubble, then Copy, then "Explore next" (newest answer only).
    private func answerBubble(_ message: ChatMessage) -> some View {
        VStack(alignment: .leading, spacing: 14) {

            VStack(alignment: .leading, spacing: 2) {
                Text(message.headline)
                    .fontWeight(.bold)

                ForEach(message.bodyLines, id: \.self) { line in
                    Text(line)
                }
            }
            .foregroundColor(GuruTheme.primaryText)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(RoundedRectangle(cornerRadius: 22).fill(GuruTheme.tan))

            copyButton(for: message)

            if message.id == newestAnswerID() && !isWaitingForAnswer {
                exploreNextSection(for: message)
            }
        }
    }

    // The small "Copy" button under an answer.
    private func copyButton(for message: ChatMessage) -> some View {
        Button {
            let wholeAnswer = message.headline + "\n" + message.bodyLines.joined(separator: "\n")
            UIPasteboard.general.string = wholeAnswer
        } label: {
            Label("Copy", systemImage: "doc.on.doc")
                .font(.footnote)
                .foregroundColor(GuruTheme.secondaryText)
        }
    }

    // The "Explore next" title and the follow-up questions.
    private func exploreNextSection(for message: ChatMessage) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Explore next")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(GuruTheme.secondaryText)

            ForEach(message.followUpQuestions, id: \.self) { question in
                QuestionRow(questionText: question) {
                    onQuestionTapped(question)
                }
            }
        }
    }

    // Looks for the last answer of the guru in the chat. Only that one shows "Explore next".
    private func newestAnswerID() -> UUID? {
        var newestID: UUID? = nil
        for message in messages {
            if !message.isFromUser {
                newestID = message.id
            }
        }
        return newestID
    }
}
