//
//  PracticeRoute.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import Foundation

// Every screen you can push from Practice home.
// Hashable lets NavigationStack store it in its path.
enum PracticeRoute: Hashable {
    case warmups
    case focusedAlankar
    case alankarList
    case openRiyaz

    var title: String {
        switch self {
        case .warmups:        return "Warmup Exercises"
        case .focusedAlankar: return "Focused Alankar Session"
        case .alankarList:    return "Alankar Practice"
        case .openRiyaz:      return "Open Riyaz"
        }
    }
}
