//
//  SettingsRow.swift
//  MyApp
//
//  Created by Ravi on 25/07/26.
//

import SwiftUI

struct SettingsRow: View {

    let item: SettingItem

    var body: some View {

        HStack {

            Image(systemName: item.icon)
                .frame(width: 28)

            Text(item.title)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.gray)
                .font(.caption)
        }
        .padding(.vertical, 6)
    }
}
#Preview("Settings Row") {
    SettingsRow(
        item: SettingItem(
            title: "Edit Profile",
            icon: "person.crop.circle",
            type: .navigation
        )
    )
    .padding()
}
