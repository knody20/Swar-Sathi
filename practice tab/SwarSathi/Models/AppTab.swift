//
//  AppTab.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import SwiftUI

enum AppTab: String, CaseIterable, Identifiable {
    case insights = "Insights"
    case practice = "Practice"
    case guru = "Sangeet Guru"

    var id: Self { self }
    var title: String { rawValue }

    var icon: String {
        switch self {
        case .insights: return "chart.bar.fill"
        case .practice: return "music.mic"
        case .guru:     return "book.fill"
        }
    }
}
