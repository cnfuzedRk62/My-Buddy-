//
//  FeedCell.swift
//  MyApp
//
//  Created by Ravi on 24/07/26.
//

import SwiftUI

struct FeedCell: View {

    let post: Feed

    var body: some View {

        VStack(alignment: .leading, spacing: 12) {

            // MARK: Header

            HStack {

                Image(post.userImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 35, height: 35)
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 2) {

                    HStack(spacing: 4) {

                        Text(post.userName)
                            .font(.headline)

                        if post.isVerified {
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundStyle(.blue)
                                .font(.caption)
                        }
                    }

                    Text(post.time)
                        .font(.caption)
                        .foregroundStyle(.gray)
                }

                Spacer()

                Button {

                } label: {
                    Image(systemName: "ellipsis")
                        .foregroundStyle(.primary)
                }
            }
            .padding(.horizontal)

            // MARK: Post Image

            Image(post.postImage)
                .resizable()
                .scaledToFill()
                .frame(height: 350)
                .frame(maxWidth: .infinity)
                .clipped()

            // MARK: Action Buttons

            HStack(spacing: 18) {

                Button {

                } label: {
                    Image(systemName: "heart")
                }

                Button {

                } label: {
                    Image(systemName: "bubble.right")
                }

                Button {

                } label: {
                    Image(systemName: "paperplane")
                }

                Spacer()

                Button {

                } label: {
                    Image(systemName: "bookmark")
                }
            }
            .font(.title3)
            .foregroundStyle(.primary)
            .padding(.horizontal)

            // MARK: Likes

            Text("\(post.likes) likes")
                .fontWeight(.semibold)
                .padding(.horizontal)

            // MARK: Caption

            
                Text("\(Text(post.userName).bold()) \(Text(post.caption))")

            .padding(.horizontal)

            Divider()
        }
    }
}

#Preview {
    FeedCell(
        post: Feed(
            userName: "Rahul Sharma",
            userImage: "friend1",
            isVerified: true,
            postImage: "post1",
            likes: 245,
            caption: "Enjoying the beautiful weather ☀️",
            time: "2h"
        )
    )
}
