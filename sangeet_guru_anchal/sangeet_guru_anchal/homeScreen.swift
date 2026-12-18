//
//  homeScreen.swift
//  sangeet_guru_anchal
//
//  Created by Super Charge 1 on 09/12/26.
//
import SwiftUI

struct HomeScreen: View {

    @State private var selectedCategory = "Basics"
    // matched to "category" in guru_content.json
    private let categoryNames = ["Basics", "Swaras", "Alankars", "Raags"]

    let onQuestionTapped: (String) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                heroCard
                categoryTabs

                Text("Suggested questions")
                    .font(.subheadline)
                    .foregroundColor(GuruTheme.primaryText)

                // If the JSON file could not be loaded
                
                if GuruContent.allAnswers.isEmpty {
                    Text("No questions loaded. Add guru_content.json to the app target and check the Xcode console.")
                        .font(.footnote)
                        .foregroundColor(GuruTheme.secondaryText)
                }

                // One row for every question of the selected tab.
                ForEach(GuruContent.questions(inCategory: selectedCategory), id: \.self) { question in
                    QuestionRow(questionText: question) {                   //SangeetGuruView
                        onQuestionTapped(question)
                    }
                }
            }
            .padding(24)
        }
    }

    // for quotation display
    private var heroCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: "book")
                .font(.title2)
                .foregroundColor(GuruTheme.maroon)

            Text("A little curiosity. A deeper practice.")
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(GuruTheme.primaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(RoundedRectangle(cornerRadius: 24).fill(GuruTheme.heroCardBackground))
    }

    // category
    private var categoryTabs: some View {
        HStack(spacing: 0) {
            ForEach(categoryNames, id: \.self) { tab in
                Button {
                    selectedCategory = tab
                } label: {
                    Text(tab)
                        .font(.subheadline)
                        .foregroundColor(tab == selectedCategory ? .white : GuruTheme.primaryText)
                        .padding(.vertical, 11)
                        .frame(maxWidth: .infinity)
                        .background(Capsule().fill(tab == selectedCategory ? GuruTheme.maroon : Color.clear))
                }
            }
        }
        .padding(4)
        .background(Capsule().fill(GuruTheme.tan))
    }
}
