//
//  FeedView.swift
//  MyApp
//
//  Created by Ravi on 24/07/26.
//

import SwiftUI

struct FeedView: View {
    
     private var viewModel = FriendsViewModel()
    
    var body: some View {
        
        NavigationStack {
            
            VStack(alignment: .leading, spacing: 16) {
                ScrollView(.vertical, showsIndicators: false) {
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        
                        LazyHStack(spacing: 16) {
                            
                            ForEach(viewModel.friends) { friend in
                                
                                NavigationLink(value: friend) {
                                    StoryCell(storyObject: friend)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal)
                    }
                    .frame(height: 150)
                    
                    
                    Divider()
                    
                    LazyVStack(spacing: 25) {
                        
                        ForEach(viewModel.posts) { post in
                            
                            FeedCell(post: post)
                        }
                    }
                    
                    Spacer()
                }
                
            }.navigationDestination(for: FriendsModel.self) { friend in
                ProfileDetailView(profileObject: friend)
            }
            .frame(maxWidth: .infinity,
                   maxHeight: .infinity,
                   alignment: .top)      // <-- Important
            .navigationTitle("Feed")
        }
    }
}

#Preview {
    FeedView()
}
