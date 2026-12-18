//
//  BigTile.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import SwiftUI

struct BigTile: View {
    let icon: String
    let title: String
    let subtitle: String
    var isPrimary: Bool = true      // maroon if true, sand if false

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Image(systemName: icon)
                .font(.title2)
                .padding(.bottom, 24)

            //Spacer(minLength: 0)
            Spacer()

            Text(title).font(.headline)
            Text(subtitle)
                .font(.footnote)
                .opacity(0.8)
        }
        .foregroundStyle(isPrimary ? Color.white : AppColor.ink)
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 170)
        .background(isPrimary ? AppColor.maroon : AppColor.sand,
                    in: RoundedRectangle(cornerRadius: AppRadius.card))
    }
}
