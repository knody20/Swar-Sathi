//
//  SangeetGuruView.swift
//  sangeet_guru_anchal
//
//  Created by Super Charge 1 on 09/12/26.
//
import SwiftUI


struct SangeetGuruView: View {

    // Things that can change on the screen. When they change, SwiftUI redraws the screen.
    @State private var chatMessages: [ChatMessage] = []     // everything said in the chat
    @State private var typedQuestion = ""                    // what is typed in the input bar
    @State private var isWaitingForAnswer = false            // true for a moment after a question

    // True once the first question has been asked.
    private var isChatStarted: Bool {
        return !chatMessages.isEmpty
    }

    var body: some View {
        VStack(spacing: 0) {
            headerView

            if isChatStarted {
                ChatScreen(messages: chatMessages,
                           isWaitingForAnswer: isWaitingForAnswer,
                           onQuestionTapped: askQuestion)
            } else {
                HomeScreen(onQuestionTapped: askQuestion)
            }

            questionInputBar
        }
        .background(GuruTheme.screenBackground.ignoresSafeArea())
    }

    // What happens when a question is asked

    private func askQuestion(_ questionText: String) {
        let question = questionText.trimmingCharacters(in: .whitespacesAndNewlines)

        // Do nothing for an empty question, or while we are still answering.
        if question.isEmpty || isWaitingForAnswer {
            return
        }

        // 1. Show the user's question straight away.
        let userMessage = ChatMessage(isFromUser: true,
                                      headline: "",
                                      bodyLines: [question],
                                      followUpQuestions: [])
        chatMessages.append(userMessage)
        typedQuestion = ""
        isWaitingForAnswer = true

        // 2. Wait a short moment (0.4 seconds), then show the guru's answer.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            let answer = GuruContent.answer(forQuestion: question)
            let answerMessage = ChatMessage(isFromUser: false,
                                            headline: answer.headline,
                                            bodyLines: answer.bodyLines,
                                            followUpQuestions: answer.followUpQuestions)
            chatMessages.append(answerMessage)
            isWaitingForAnswer = false
        }
    }

    // Clears everything and goes back to the Home screen.
    private func startNewChat() {
        chatMessages = []
        typedQuestion = ""
        isWaitingForAnswer = false
    }

    // Top of the screen

    private var headerView: some View {
        HStack(alignment: .top) {
            // The title is only shown on the Home screen.
            if !isChatStarted {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Sangeet Guru")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(GuruTheme.maroon)

                    Text("Understand the music you practise.")
                        .font(.subheadline)
                        .foregroundColor(GuruTheme.secondaryText)
                }
            }

            Spacer()

            // The "new chat" button is only shown in the chat.
            if isChatStarted {
                Button(action: startNewChat) {
                    Image(systemName: "square.and.pencil")
                        .font(.title3)
                        .foregroundColor(GuruTheme.maroon)
                }
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 8)
    }

    // Bottom of the screen

    private var questionInputBar: some View {
        HStack {
            TextField(isChatStarted ? "Ask a follow-up…" : "Ask your question…", text: $typedQuestion)
                .foregroundColor(GuruTheme.primaryText)
                .onSubmit {
                    askQuestion(typedQuestion)
                }

            Button {
                askQuestion(typedQuestion)
            } label: {
                Image(systemName: "arrow.up")
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(Circle().fill(GuruTheme.maroon))
            }
        }
        .padding(.leading, 20)
        .padding(.trailing, 8)
        .padding(.vertical, 8)
        .background(Capsule().fill(GuruTheme.tan))
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
    }
}

// One tappable question. Used for the home suggestions and for "Explore next".
struct QuestionRow: View {
    let questionText: String
    let onTap: () -> Void           // what to do when the row is tapped

    var body: some View {
        Button(action: onTap) {
            Text(questionText)
                .foregroundColor(GuruTheme.primaryText)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(18)
                .background(RoundedRectangle(cornerRadius: 16).fill(GuruTheme.questionRowBackground))
        }
    }
}

// Preview (Editor > Canvas)

struct SangeetGuruView_Previews: PreviewProvider {
    static var previews: some View {
        SangeetGuruView()
    }
}
