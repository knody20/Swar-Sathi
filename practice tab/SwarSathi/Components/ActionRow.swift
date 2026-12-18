//
//  ActionRow.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import SwiftUI

struct ActionRow: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(AppColor.maroon)
                .frame(width: 44, height: 44)
                .background(AppColor.sandSoft,
                            in: RoundedRectangle(cornerRadius: AppRadius.control))

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(AppColor.ink)
                Text(subtitle)
                    .font(.footnote)
                    .foregroundStyle(AppColor.muted)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(AppColor.muted)
        }
        .cardStyle()
    }
}
