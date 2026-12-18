//
//  CardStyle.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import SwiftUI

//Content is a type provided by the ViewModifier protocol, whereas content is the parameter name.

//view modifier protocol is used whhen we want to create our own modifier

struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppColor.card,
                        in: RoundedRectangle(cornerRadius: AppRadius.card))
            .overlay(
                RoundedRectangle(cornerRadius: AppRadius.card)
                    .stroke(AppColor.cardStroke, lineWidth: 1)
            )
    }
}

//when .cardStyle() is applied it calls the func below
extension View {
    func cardStyle() -> some View {
        modifier(CardStyle())
    }
}
