//
//  StoryCell.swift
//  MyApp
//
//  Created by Ravi on 24/07/26.
//

import SwiftUI

struct StoryCell: View {
    let storyObject : FriendsModel?
    var body: some View {
        
        VStack(spacing: 15) {
            Image(storyObject?.image ?? "one").resizable()
                .scaledToFill()
                .frame(width: 70, height: 70)
                .clipShape(Circle())
            Text(storyObject?.name ?? "").bold()
        }
        
    }
}

#Preview {
    StoryCell(storyObject: FriendsModel(name: "Ravi", age: 33, isverifiend: true, image: "one"))
}
