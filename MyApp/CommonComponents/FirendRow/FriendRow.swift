//
//  FriendRow.swift
//  MyApp
//
//  Created by Ravi on 24/07/26.
//

import SwiftUI

struct FriendRow: View {

    let friend: FriendsModel

    var body: some View {

        HStack(spacing: 15) {

            Image(friend.image)
                .resizable()
                .scaledToFill()
                .frame(width: 65, height: 65)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 6) {

                HStack(spacing: 4) {

                    Text(friend.name)
                        .font(.headline)

                    if friend.isverifiend {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(.blue)
                    }
                }

                Text("Age: \(friend.age)")
                    .font(.subheadline)
                    .foregroundStyle(.gray)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.gray)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.06),
                radius: 5,
                x: 0,
                y: 2)
    }
}

#Preview {
    FriendRow(
           friend: FriendsModel(
               name: "Rahul",
               age: 25,
               isverifiend: true,
               image: "one"
           )
       )
}
