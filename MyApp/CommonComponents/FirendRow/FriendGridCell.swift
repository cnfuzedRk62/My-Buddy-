//
//  FriendGridCell.swift
//  MyApp
//
//  Created by Ravi on 27/07/26.
//

import SwiftUI

struct FriendGridCell: View {

    let friend: FriendsModel

    var body: some View {

        VStack(spacing: 12) {

            Image(friend.image)
                .resizable()
                .scaledToFill()
                .frame(width: 90, height: 90)
                .clipShape(Circle())

            HStack(spacing: 4) {

                Text(friend.name)
                    .font(.headline)

                if friend.isverifiend {

                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.blue)
                        .font(.caption)
                }
            }

            Text("Age \(friend.age)")
                .foregroundStyle(.secondary)
                .font(.subheadline)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(radius: 2)
    }
}

#Preview {
    FriendGridCell(friend: FriendsModel(name: "Ravi", age: 34, isverifiend: true, image: "one"))
}
